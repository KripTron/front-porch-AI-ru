// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:convert';
import 'dart:io';
import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:front_porch_ai/database/database.dart';
import 'package:front_porch_ai/models/models.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/services/localized_message.dart';
import 'package:front_porch_ai/services/image/civitai_client.dart';
import 'package:front_porch_ai/services/image/civitai_credentials.dart';
import 'package:front_porch_ai/services/web/auth/auth_service.dart';
import 'package:front_porch_ai/services/web/auth/password_hasher.dart';
import 'package:front_porch_ai/services/web/auth/rate_limiter.dart';
import 'package:front_porch_ai/services/web/facade/settings_facade.dart';
import 'package:front_porch_ai/services/web/facade/backend_facade.dart';
import 'package:front_porch_ai/services/web/facade/chat_facade.dart';
import 'package:front_porch_ai/services/web/facade/group_facade.dart';
import 'package:front_porch_ai/services/web/facade/group_draft_opening.dart';
import 'package:front_porch_ai/services/web/facade/story_export_facade.dart';
import 'package:front_porch_ai/services/web/facade/voice_facade.dart';
import 'package:front_porch_ai/services/web/facade/image_facade.dart';
import 'package:front_porch_ai/services/web/facade/character_facade.dart';
import 'package:front_porch_ai/services/web/facade/world_from_wiki_facade.dart';
import 'package:front_porch_ai/services/web/facade/world_facade.dart';
import 'package:front_porch_ai/services/web/routes/settings_routes.dart';
import 'package:front_porch_ai/services/web/routes/backend_routes.dart';
import 'package:front_porch_ai/services/web/routes/chat_routes.dart';
import 'package:front_porch_ai/services/web/routes/group_routes.dart';
import 'package:front_porch_ai/services/web/routes/story_export_routes.dart';
import 'package:front_porch_ai/services/web/routes/voice_routes.dart';
import 'package:front_porch_ai/services/web/routes/image_desk_routes.dart';
import 'package:front_porch_ai/services/web/routes/auth_routes.dart';
import 'package:front_porch_ai/services/web/routes/civitai_routes.dart';
import 'package:front_porch_ai/services/web/routes/character_routes.dart';
import 'package:front_porch_ai/services/web/middleware/auth_middleware.dart';
import 'package:front_porch_ai/services/web/routes/stream_routes.dart';
import 'package:front_porch_ai/services/web/routes/world_from_wiki_routes.dart';
import 'package:front_porch_ai/services/web/routes/world_routes.dart';
import 'package:front_porch_ai/services/web/streaming/stream_hub.dart';
import 'package:front_porch_ai/services/web/web_server_deps.dart';
import 'package:front_porch_ai/services/web/util/image_thumbnails.dart';
import 'package:shelf/shelf.dart' as shelf;
import 'package:shelf/shelf_io.dart' as shelf_io;
import 'package:shelf_router/shelf_router.dart';

import '../../golden/support/fakes.dart';

class _Llm extends FakeLLMProvider {
  final OpenRouterService remote = OpenRouterService();
  @override
  OpenRouterService get openRouterService => remote;
}

class _Hasher extends PasswordHasher {
  @override
  Future<String> hash(String password) async => password;
  @override
  Future<bool> verify(String password, String encoded) async => password == encoded;
}

class _BlockingTts extends FakeTtsService {
  final pending = Completer<File?>();
  @override
  Future<File?> generateAudioFile(String text, {String? voiceKey}) => pending.future;
}

class _Models extends Fake implements ModelManager {}

class _ChatFacade extends Fake implements ChatFacade {}

class _BusyChatFacade extends Fake implements ChatFacade {
  @override
  String? sendRefusal(String text, {bool withImage = false}) => null;
  @override
  LocalizedMessage? get sendBusyMessage => LocalizedMessage('chat.busy_generating', 'A reply is still being written.');
}

class _GroupFacade extends Fake implements GroupFacade {
  @override
  GroupDraftOpening? get opening => null;
}

class _Backend extends BackendFacade {
  _Backend(StorageService storage) : super(_Llm(), storage, _Models());
  @override
  Map<String, dynamic> status() => {'running': false};
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('chat send preserves the source busy code and full fallback', () async {
    final router = Router();
    WebChatRoutes(_BusyChatFacade(), router);
    final response = await router.call(
      shelf.Request('POST', Uri.parse('http://localhost/api/chat/send'), body: jsonEncode({'text': 'hello'})),
    );
    final body = jsonDecode(await response.readAsString()) as Map;
    expect(response.statusCode, 409);
    expect(body['error'], 'A reply is still being written. Send it again once it finishes.');
    expect(body['i18n']['error'], {'code': 'chat.busy_generating', 'args': {}});
  });

  test('group draft refusal carries code and unchanged fallback', () async {
    final root = await Directory.systemTemp.createTemp('localization_group_');
    addTearDown(() => root.delete(recursive: true));
    final router = Router();
    WebGroupRoutes(_GroupFacade(), router, thumbnails: ThumbnailCache(root));
    final response = await router.call(shelf.Request('POST', Uri.parse('http://localhost/api/groups/draft/scenario'), body: '{}'));
    final body = jsonDecode(await response.readAsString()) as Map;
    expect(response.statusCode, 503);
    expect(body['error'], 'No model provider is set up.');
    expect(body['i18n']['error'], {'code': 'group.model_provider_missing', 'args': {}});
  });

  test('chat route keeps validation status and fallback', () async {
    final router = Router();
    WebChatRoutes(_ChatFacade(), router);
    final response = await router.call(shelf.Request('POST', Uri.parse('http://localhost/api/chat/send'), body: jsonEncode({'text': ''})));
    final body = jsonDecode(await response.readAsString()) as Map;
    expect(response.statusCode, 400);
    expect(body['error'], 'text is required');
    expect(body['i18n']['error'], {'code': 'chat.text_required', 'args': {}});
  });

  test('voice route labels an empty transcription without changing status', () async {
    final root = await Directory.systemTemp.createTemp('localization_voice_');
    final storage = StorageService.sandbox(root.path);
    final tts = FakeTtsService();
    final stt = FakeSttService();
    addTearDown(() async {
      tts.dispose();
      stt.dispose();
      storage.dispose();
      await root.delete(recursive: true);
    });
    final router = Router();
    WebVoiceRoutes(VoiceFacade(tts, stt, storage), router);
    final response = await router.call(shelf.Request('POST', Uri.parse('http://localhost/api/stt/transcribe'), body: ''));
    final body = jsonDecode(await response.readAsString()) as Map;
    expect(response.statusCode, 400);
    expect(body['error'], 'audio body is required');
    expect(body['i18n']['error'], {'code': 'voice.audio_required', 'args': {}});
    final accent = await router.call(
      shelf.Request('POST', Uri.parse('http://localhost/api/voice/zonos/preview'), body: jsonEncode({'zonosAccent': 'invalid'})),
    );
    final accentBody = jsonDecode(await accent.readAsString()) as Map;
    expect(accent.statusCode, 400);
    expect(accentBody['error'], 'Unsupported ZONOS3 accent or strength');
    expect(accentBody['i18n']['error']['code'], 'voice.unsupported_accent');
  });

  test('backend restart refusal keeps HTTP 200 and localizable text', () async {
    final root = await Directory.systemTemp.createTemp('localization_backend_');
    final db = AppDatabase.forTesting();
    final storage = StorageService.sandbox(root.path);
    addTearDown(() async {
      storage.dispose();
      await db.close();
      await root.delete(recursive: true);
    });
    final router = Router();
    WebBackendRoutes(
      WebServerDeps(storage: storage, db: db, auth: AuthService(db)),
      router,
      backend: _Backend(storage),
    );
    final response = await router.call(shelf.Request('POST', Uri.parse('http://localhost/api/backend/restart')));
    final body = jsonDecode(await response.readAsString()) as Map;
    expect(response.statusCode, 200);
    expect(body['refused'], 'Please select a model.');
    expect(body['i18n']['refused'], {'code': 'backend.restart_refused', 'args': {}});
  });

  test('audiobook HTTP snapshot matches websocket progress', () async {
    final root = await Directory.systemTemp.createTemp('localization_audiobook_');
    final db = AppDatabase.forTesting();
    final storage = StorageService.sandbox(root.path);
    await storage.ttsSettings.setTtsEnabled(true);
    final repo = StoryRepository(db);
    final project = await repo.createProject(title: 'Synthetic story');
    final tts = _BlockingTts();
    final hub = StreamHub(const Stream.empty(), () => false);
    final facade = StoryExportFacade(repo, tts, storage, hub);
    final router = Router();
    StreamRoutes(WebServerDeps(storage: storage, db: db, auth: AuthService(db), streamHub: hub), router);
    WebStoryExportRoutes(facade, router);
    final server = await shelf_io.serve(router.call, InternetAddress.loopbackIPv4, 0);
    final socket = await WebSocket.connect('ws://127.0.0.1:${server.port}/api/ws');
    final connected = Completer<void>();
    final progress = Completer<Map<String, dynamic>>();
    final finished = Completer<void>();
    socket.listen((dynamic raw) {
      final event = jsonDecode(raw as String) as Map<String, dynamic>;
      if (event['event'] == 'connected') connected.complete();
      if (event['event'] == 'story_audiobook_status' &&
          event['i18n']?['status']?['code'] == 'audiobook.synthesizing' &&
          !progress.isCompleted) {
        progress.complete(event);
      }
      if (event['event'] == 'story_audiobook_error' && !finished.isCompleted) finished.complete();
    });
    addTearDown(() async {
      if (!tts.pending.isCompleted) tts.pending.complete(null);
      await socket.close();
      await server.close(force: true);
      await hub.dispose();
      tts.dispose();
      repo.dispose();
      storage.dispose();
      await db.close();
      await root.delete(recursive: true);
    });
    await connected.future.timeout(const Duration(seconds: 5));
    final missing = await router.call(shelf.Request('GET', Uri.parse('http://localhost/api/stories/${project.dbId}/audiobook')));
    final missingBody = jsonDecode(await missing.readAsString()) as Map;
    expect(missing.statusCode, 404);
    expect(missingBody['error'], 'Audiobook not ready');
    expect(missingBody['i18n']['error']['code'], 'audiobook.not_ready');
    final started = await router.call(shelf.Request('POST', Uri.parse('http://localhost/api/stories/${project.dbId}/audiobook')));
    expect(started.statusCode, 200);
    final event = await progress.future.timeout(const Duration(seconds: 5));
    final response = await router.call(shelf.Request('GET', Uri.parse('http://localhost/api/stories/${project.dbId}/audiobook/status')));
    final snapshot = jsonDecode(await response.readAsString()) as Map;
    expect(snapshot['status'], event['status']);
    expect(snapshot['i18n']['status'], event['i18n']['status']);
    expect(snapshot['i18n']['status']['args'], {'block': 1, 'totalBlocks': 1});
    tts.pending.complete(null);
    await finished.future.timeout(const Duration(seconds: 5));
  });

  test('character import conflict carries source and error descriptors', () async {
    final root = await Directory.systemTemp.createTemp('localization_import_');
    final db = AppDatabase.forTesting();
    final storage = StorageService.sandbox(root.path);
    final repo = CharacterRepository(db, storage);
    await repo.whenLoaded;
    addTearDown(() async {
      repo.dispose();
      storage.dispose();
      await db.close();
      await root.delete(recursive: true);
    });
    final original = CharacterCard(name: 'Test Duplicate', description: 'fixture');
    final originalPath = '${root.path}/original.png';
    await V2CardService().saveCardAsPng(original, originalPath, null);
    original.imagePath = originalPath;
    await repo.addCharacter(original);
    final incomingPath = '${root.path}/incoming.png';
    await V2CardService().saveCardAsPng(CharacterCard(name: 'Test Duplicate', description: 'other'), incomingPath, null);
    final router = Router();
    WebCharacterRoutes(CharacterFacade(db, storage, null, null, repo), router, thumbnails: ThumbnailCache(storage.webThumbnailCacheDir));
    final response = await router.call(
      shelf.Request(
        'POST',
        Uri.parse('http://localhost/api/characters/import?filename=incoming.png&collision=ask'),
        body: await File(incomingPath).readAsBytes(),
      ),
    );
    final body = jsonDecode(await response.readAsString()) as Map;
    expect(response.statusCode, 409);
    expect(body['error'], 'name_collision');
    expect(body['status'], 'name_collision');
    expect(body['i18n']['status']['code'], 'import.name_collision');
    expect(body['i18n']['error']['code'], 'import.name_collision');
    final empty = await router.call(
      shelf.Request('POST', Uri.parse('http://localhost/api/characters/import?filename=empty.png'), body: ''),
    );
    final emptyBody = jsonDecode(await empty.readAsString()) as Map;
    expect(empty.statusCode, 400);
    expect(emptyBody['error'], 'Empty upload');
    expect(emptyBody['i18n']['error']['code'], 'import.empty_upload');
  });

  test('CivitAI refusal retains its machine code', () async {
    final db = AppDatabase.forTesting();
    final root = await Directory.systemTemp.createTemp('localization_civitai_');
    addTearDown(() async {
      await db.close();
      await root.delete(recursive: true);
    });
    final store = CivitaiCredentialStore(readKey: (_) async => null, writeKey: (_, _) async {}, deleteKey: (_) async {});
    final router = Router();
    CivitaiRoutes(router, auth: AuthService(db), adultAllowed: () => false, relay: CivitaiRelay(store), rootFor: (_) => root.path);
    final response = await router.call(
      shelf.Request(
        'POST',
        Uri.parse('http://localhost/api/image/civitai/download'),
        body: '{}',
        context: {kAuthUserIdContextKey: 'local'},
      ),
    );
    final body = jsonDecode(await response.readAsString()) as Map;
    expect(response.statusCode, 400);
    expect(body['code'], 'bad_request');
    expect(body['error'], 'versionId is required');
    expect(body['i18n']['error'], {'code': 'civitai.version_required', 'args': {}});
    final missingKey = await router.call(
      shelf.Request(
        'POST',
        Uri.parse('http://localhost/api/image/civitai/download'),
        body: jsonEncode({'versionId': 1, 'backend': 'comfyui'}),
        context: {kAuthUserIdContextKey: 'local'},
      ),
    );
    final missingBody = jsonDecode(await missingKey.readAsString()) as Map;
    expect(missingKey.statusCode, 400);
    expect(missingBody['code'], 'key_missing');
    expect(missingBody['i18n']['error'], {'code': 'civitai.key_missing', 'args': {}});
  });

  test('image studio refusal keeps its existing machine code', () async {
    final root = await Directory.systemTemp.createTemp('localization_image_');
    final db = AppDatabase.forTesting();
    final storage = StorageService.sandbox(root.path);
    final image = ImageGenService(storage);
    addTearDown(() async {
      image.dispose();
      storage.dispose();
      await db.close();
      await root.delete(recursive: true);
    });
    final router = Router();
    ImageDeskRoutes(
      router,
      deps: WebServerDeps(storage: storage, db: db, auth: AuthService(db)),
      image: ImageFacade(image, storage),
    );
    final response = await router.call(
      shelf.Request('POST', Uri.parse('http://localhost/api/image/studio/pick'), body: jsonEncode({'kind': 'invalid'})),
    );
    final body = jsonDecode(await response.readAsString()) as Map;
    expect(response.statusCode, 400);
    expect(body['code'], 'bad_request');
    expect(body['error'], 'Pick a model, a graph or a slot.');
    expect(body['i18n']['error'], {'code': 'image.selection_required', 'args': {}});
  });

  test('login keeps denial and rate limit wire details', () async {
    final root = await Directory.systemTemp.createTemp('localization_auth_');
    final db = AppDatabase.forTesting();
    final storage = StorageService.sandbox(root.path);
    final limiter = RateLimiter();
    final auth = AuthService(db, passwordHasher: _Hasher(), rateLimiter: limiter);
    addTearDown(() async {
      storage.dispose();
      await db.close();
      await root.delete(recursive: true);
    });
    final router = Router();
    WebAuthRoutes(WebServerDeps(storage: storage, db: db, auth: auth), router);
    final setup = await router.call(
      shelf.Request('POST', Uri.parse('http://localhost/api/auth/setup'), body: jsonEncode({'username': 'test', 'password': 'password'})),
    );
    final setupBody = jsonDecode(await setup.readAsString()) as Map;
    expect(setup.statusCode, 403);
    expect(setupBody['setupTokenRequired'], isTrue);
    expect(setupBody['i18n']['error']['code'], 'auth.setup_token_required');
    expect(await auth.setupAccount('test', 'password', isDirectLoopbackClient: true), SetupStatus.success);
    Future<shelf.Response> login() => router.call(
      shelf.Request('POST', Uri.parse('http://localhost/api/auth/login'), body: jsonEncode({'username': 'test', 'password': 'wrong'})),
    );
    final denied = await login();
    final deniedBody = jsonDecode(await denied.readAsString()) as Map;
    expect(denied.statusCode, 401);
    expect(deniedBody['error'], 'Invalid credentials');
    expect(deniedBody['i18n']['error']['code'], 'auth.invalid_credentials');
    for (var i = 0; i < 49; i++) {
      limiter.recordFailure('other$i', null);
    }
    final limited = await login();
    final limitedBody = jsonDecode(await limited.readAsString()) as Map;
    expect(limited.statusCode, 429);
    expect(limited.headers['retry-after'], '300');
    expect(limitedBody['retryAfter'], 300);
    expect(limitedBody['i18n']['error'], {
      'code': 'auth.rate_limited',
      'args': {'retryAfterSeconds': 300},
    });
  });

  test('chat climate route preserves the facade error descriptor', () async {
    final root = await Directory.systemTemp.createTemp('localization_climate_');
    final db = AppDatabase.forTesting();
    final storage = StorageService.sandbox(root.path);
    addTearDown(() async {
      storage.dispose();
      await db.close();
      await root.delete(recursive: true);
    });
    final router = Router();
    final worlds = WorldRepository(storage, db);
    await worlds.ready;
    addTearDown(worlds.dispose);
    WebWorldRoutes(WorldFacade(worlds), router);
    final response = await router.call(
      shelf.Request('POST', Uri.parse('http://localhost/api/chat/climate'), body: jsonEncode({'biomeId': 'temperate'})),
    );
    final body = jsonDecode(await response.readAsString()) as Map;
    expect(response.statusCode, 400);
    expect(body['error'], 'No active chat');
    expect(body['i18n']['error'], {'code': 'world.no_active_chat', 'args': {}});
  });

  test('world context route carries typed refusal metadata', () async {
    final root = await Directory.systemTemp.createTemp('localization_world_');
    final storage = StorageService.sandbox(root.path);
    final chat = FakeChatService();
    addTearDown(() async {
      chat.dispose();
      storage.dispose();
      await root.delete(recursive: true);
    });
    final router = Router();
    WebWorldFromWikiRoutes(WorldFromWikiFacade(_Llm(), storage, null, chat), router);
    final response = await router.call(
      shelf.Request('POST', Uri.parse('http://localhost/api/worlds/from-wiki/context'), body: jsonEncode({'contextSize': 1})),
    );
    final body = jsonDecode(await response.readAsString()) as Map;
    expect(response.statusCode, 400);
    expect(body['error'], contains('contextSize must be'));
    expect(body['i18n']['error']['code'], 'world_wiki.invalid_context_size');
    expect(body['i18n']['error']['args']['minimumTokens'], isA<int>());
  });

  test('settings route reports invalid requests before writing', () async {
    final root = await Directory.systemTemp.createTemp('localization_transport_');
    final db = AppDatabase.forTesting();
    final storage = StorageService.sandbox(root.path);
    addTearDown(() async {
      storage.dispose();
      await db.close();
      await root.delete(recursive: true);
    });
    final router = Router();
    WebSettingsRoutes(
      WebServerDeps(storage: storage, db: db, auth: AuthService(db), settingsFacade: SettingsFacade(storage, _Llm())),
      router,
    );
    Future<shelf.Response> post(String body) => router.call(shelf.Request('POST', Uri.parse('http://localhost/api/settings'), body: body));

    final malformed = await post('{');
    final malformedBody = jsonDecode(await malformed.readAsString()) as Map;
    expect(malformed.statusCode, 400);
    expect(malformedBody['error'], 'Invalid JSON body');
    expect(malformedBody['i18n']['error']['code'], 'request.invalid_json');

    final refused = await post(
      jsonEncode({
        'languageSettings': {'interfaceLanguage': 'ru', 'speechRecognitionLanguage': null},
        'evaluationMinimized': true,
      }),
    );
    final refusedBody = jsonDecode(await refused.readAsString()) as Map;
    expect(refused.statusCode, 400);
    expect(refusedBody['i18n']['error']['code'], 'settings.invalid_language_field');
    expect(storage.languageSettings.interfaceLanguage, 'en');
    expect(storage.uiSettings.evaluationMinimized, isFalse);
  });

  test('websocket flushes tokens before generation error', () async {
    final root = await Directory.systemTemp.createTemp('localization_ws_');
    final db = AppDatabase.forTesting();
    final storage = StorageService.sandbox(root.path);
    final tokens = StreamController<String>();
    final hub = StreamHub(tokens.stream, () => false);
    final router = Router();
    StreamRoutes(WebServerDeps(storage: storage, db: db, auth: AuthService(db), streamHub: hub), router);
    final server = await shelf_io.serve(router.call, InternetAddress.loopbackIPv4, 0);
    final socket = await WebSocket.connect('ws://127.0.0.1:${server.port}/api/ws');
    final events = <Map<String, dynamic>>[];
    final done = Completer<void>();
    socket.listen((dynamic raw) {
      final event = jsonDecode(raw as String) as Map<String, dynamic>;
      events.add(event);
      if (event['event'] == 'connected') {
        tokens.add('hello');
        tokens.add('__ERROR__');
      }
      if (event['event'] == 'error') done.complete();
    });
    addTearDown(() async {
      await socket.close();
      await server.close(force: true);
      await hub.dispose();
      await tokens.close();
      storage.dispose();
      await db.close();
      await root.delete(recursive: true);
    });
    await done.future.timeout(const Duration(seconds: 5));
    expect(events.map((e) => e['event']), ['connected', 'token', 'error']);
    expect(events[1]['data'], 'hello');
    expect(events[2]['i18n']['error'], {'code': 'chat.generation_failed', 'args': {}});
  });
}

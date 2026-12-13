// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:front_porch_ai/database/database.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/services/web/auth/auth_service.dart';
import 'package:front_porch_ai/services/web/facade/settings_facade.dart';
import 'package:front_porch_ai/services/web/routes/settings_routes.dart';
import 'package:front_porch_ai/services/web/web_server_deps.dart';
import 'package:shelf/shelf.dart' as shelf;
import 'package:shelf_router/shelf_router.dart';
import '../golden/support/fakes.dart';

class _Llm extends FakeLLMProvider {
  final OpenRouterService remote = OpenRouterService();
  @override
  OpenRouterService get openRouterService => remote;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'settings route validates before writing and returns effective languages',
    () async {
      final root = await Directory.systemTemp.createTemp('language_routes_');
      final db = AppDatabase.forTesting();
      final storage = StorageService.sandbox(root.path);
      addTearDown(() async {
        storage.dispose();
        await db.close();
        await root.delete(recursive: true);
      });
      final router = Router();
      WebSettingsRoutes(
        WebServerDeps(
          storage: storage,
          db: db,
          auth: AuthService(db),
          settingsFacade: SettingsFacade(storage, _Llm()),
        ),
        router,
      );
      Future<shelf.Response> request(String method, [Object? body]) =>
          router.call(
            shelf.Request(
              method,
              Uri.parse('http://localhost/api/settings'),
              headers: {'content-type': 'application/json'},
              body: body == null ? null : jsonEncode(body),
            ),
          );
      final invalid = await request('POST', {
        'languageSettings': {
          'interfaceLanguage': 'ru',
          'speechRecognitionLanguage': null,
        },
        'evaluationMinimized': true,
      });
      expect(invalid.statusCode, 400);
      expect(jsonDecode(await invalid.readAsString()), contains('error'));
      expect(storage.languageSettings.interfaceLanguage, 'en');
      expect(storage.uiSettings.evaluationMinimized, isFalse);
      for (final value in [
        null,
        1,
        'ru',
        <String, Object>{'unknown': 'en'},
        <String, Object>{'interfaceLanguage': 'auto'},
        <String, Object>{'generatedContentLanguage': false},
      ]) {
        final rejected = await request('POST', {
          'languageSettings': value,
          'evaluationMinimized': true,
        });
        expect(rejected.statusCode, 400, reason: '$value');
        expect(jsonDecode(await rejected.readAsString()), contains('error'));
        expect(storage.uiSettings.evaluationMinimized, isFalse);
        expect(storage.languageSettings.interfaceLanguage, 'en');
      }
      final changed = await request('POST', {
        'languageSettings': {
          'interfaceLanguage': 'ru',
          'speechRecognitionLanguage': 'auto',
        },
      });
      expect(changed.statusCode, 200);
      final response = jsonDecode(await changed.readAsString()) as Map;
      expect(response['languageSettings'], {
        'interfaceLanguage': 'ru',
        'generatedContentLanguage': 'en',
        'speechRecognitionLanguage': 'auto',
      });
      final read = await request('GET');
      expect(read.statusCode, 200);
      expect(
        (jsonDecode(await read.readAsString()) as Map)['languageSettings'],
        response['languageSettings'],
      );
    },
  );
}

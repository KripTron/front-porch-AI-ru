// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// The generated-content-language setting steers the main reply only.
// Every path that reaches the model through TurnBlocks.assemble carries
// the directive for 'ru'; 'en' and an unset profile keep their prompts
// byte-identical. The directive never lands in stored history.

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:front_porch_ai/database/database.dart';
import 'package:front_porch_ai/models/models.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/services/chat/chat.dart'
    show kRussianContentDirective;

import '../../../integration_test/support/e2e_sandbox.dart';
import '../../helpers/chat_db_teardown.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('a Russian send carries the directive into the system prompt', () async {
    final (chat, storage, library, _) = await openIsolatedChat();
    final card = CharacterCard(name: 'Juniper', firstMessage: 'Welcome.');
    await library.addCharacter(card);
    await chat.setActiveCharacter(card);
    final llm = _CapturingLlm();
    chat.testLlmServiceOverride = llm;
    await storage.languageSettings.setGeneratedContentLanguage('ru');
    await chat.sendMessage('How are you today?');
    expect(
      llm.systemPrompts.any((p) => p.contains(kRussianContentDirective)),
      isTrue,
    );
  });

  test('Continue carries the directive too', () async {
    final (chat, storage, library, _) = await openIsolatedChat();
    final card = CharacterCard(name: 'Juniper', firstMessage: 'Welcome.');
    await library.addCharacter(card);
    await chat.setActiveCharacter(card);
    final llm = _CapturingLlm();
    chat.testLlmServiceOverride = llm;
    await storage.languageSettings.setGeneratedContentLanguage('ru');
    await chat.sendMessage('How are you today?');
    llm.systemPrompts.clear();
    await chat.continueGeneration();
    expect(
      llm.systemPrompts.any((p) => p.contains(kRussianContentDirective)),
      isTrue,
    );
  });

  test('Regeneration carries the directive too', () async {
    final (chat, storage, library, _) = await openIsolatedChat();
    final card = CharacterCard(name: 'Juniper', firstMessage: 'Welcome.');
    await library.addCharacter(card);
    await chat.setActiveCharacter(card);
    final llm = _CapturingLlm();
    chat.testLlmServiceOverride = llm;
    await storage.languageSettings.setGeneratedContentLanguage('ru');
    await chat.sendMessage('How are you today?');
    llm.systemPrompts.clear();
    await chat.regenerateLastMessage();
    expect(
      llm.systemPrompts.any((p) => p.contains(kRussianContentDirective)),
      isTrue,
    );
  });

  test('English and an unset profile carry no directive', () async {
    final (chat, storage, library, _) = await openIsolatedChat();
    final card = CharacterCard(name: 'Juniper', firstMessage: 'Welcome.');
    await library.addCharacter(card);
    await chat.setActiveCharacter(card);
    final llm = _CapturingLlm();
    chat.testLlmServiceOverride = llm;
    // Unset profile: the default is English.
    await chat.sendMessage('How are you today?');
    expect(
      llm.systemPrompts.any((p) => p.contains(kRussianContentDirective)),
      isFalse,
    );
    await storage.languageSettings.setGeneratedContentLanguage('en');
    llm.systemPrompts.clear();
    await chat.sendMessage('And now?');
    expect(
      llm.systemPrompts.any((p) => p.contains(kRussianContentDirective)),
      isFalse,
    );
  });

  test('the directive never reaches stored history', () async {
    final (chat, storage, library, _) = await openIsolatedChat();
    final card = CharacterCard(name: 'Juniper', firstMessage: 'Welcome.');
    await library.addCharacter(card);
    await chat.setActiveCharacter(card);
    final llm = _CapturingLlm();
    chat.testLlmServiceOverride = llm;
    await storage.languageSettings.setGeneratedContentLanguage('ru');
    await chat.sendMessage('How are you today?');
    final user = chat.messages.firstWhere((m) => m.isUser);
    expect(user.text, 'How are you today?');
    expect(chat.messages.last.text, isNot(contains('Respond in Russian')));
    expect(
      chat.messages.last.displayText,
      isNot(contains('Respond in Russian')),
    );
  });
}

class _CapturingLlm extends LLMService {
  final List<String> systemPrompts = [];

  @override
  bool get isReady => true;

  @override
  String get backendName => 'Content language fixture';

  @override
  Stream<String> generateStream(GenerationParams params) async* {
    systemPrompts.add(params.systemPrompt ?? '');
    yield '*waves*';
  }
}

Future<(ChatService, StorageService, CharacterRepository, GroupChatRepository)>
openIsolatedChat() async {
  final root = Directory.systemTemp.createTempSync('content_lang_');
  final originalPaths = PathProviderPlatform.instance;
  PathProviderPlatform.instance = SandboxPathProvider(root.path);
  SharedPreferences.setMockInitialValues({
    'update_auto_check': false,
    'import_llmerta_porch_memories': false,
    'realism_default': false,
    'journal_enabled': false,
    'passage_of_time_default': false,
  });
  final db = AppDatabase.forTesting(sameIsolate: true);
  final storage = StorageService();
  await storage.initialized;
  final library = CharacterRepository(db, storage);
  final groups = GroupChatRepository(storage, db);
  final chat =
      ChatService(
          KoboldService(storage),
          UserPersonaService(db),
          storage,
          WorldRepository(storage, db),
        )
        ..setDatabase(db)
        ..setCharacterRepository(library)
        ..setGroupChatRepository(groups);
  addTearDown(() async {
    await disposeChatThenCloseDb(chat, db);
    PathProviderPlatform.instance = originalPaths;
    await root.delete(recursive: true);
  });
  return (chat, storage, library, groups);
}

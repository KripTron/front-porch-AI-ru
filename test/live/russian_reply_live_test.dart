// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// The generated-content-language directive against a REAL model: with
// generatedContentLanguage='ru' the main reply prompt carries
// kRussianContentDirective, and a model that obeys it replies in Russian.
// The unit suites pin the wiring; this is the pin that the words make the
// model actually answer in the language. Never a fake model (CLAUDE.md
// ## Tests). Skips unless the provider is named, so the default run and
// CI are unaffected.
//
//   FPAI_LIVE_API_URL=http://localhost:5001/v1 FPAI_LIVE_MODEL=<id> \
//     flutter test --tags live test/live/russian_reply_live_test.dart
//
// FPAI_LIVE_API_KEY names the provider key when it needs one.

@Tags(['live'])
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:front_porch_ai/services/chat/chat.dart'
    show kRussianContentDirective;
import 'package:front_porch_ai/services/llm_service.dart';
import 'package:front_porch_ai/services/open_router_service.dart';

class _RealHttpOverrides extends HttpOverrides {}

String? _env(String key) {
  final v = Platform.environment[key]?.trim();
  return (v == null || v.isEmpty) ? null : v;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final apiUrl = _env('FPAI_LIVE_API_URL');
  final model = _env('FPAI_LIVE_MODEL');
  final savedOverrides = HttpOverrides.current;
  setUp(() => HttpOverrides.global = _RealHttpOverrides());
  tearDown(() => HttpOverrides.global = savedOverrides);

  test('the Russian directive makes a real reply Russian', () async {
    if (apiUrl == null || model == null) {
      markTestSkipped('FPAI_LIVE_API_URL / FPAI_LIVE_MODEL not set');
      return;
    }
    final llm = OpenRouterService(
      apiUrl: apiUrl,
      apiKey: _env('FPAI_LIVE_API_KEY') ?? '',
      modelName: model,
    );
    final reply = await llm
        .generateStream(
          GenerationParams(
            prompt: 'Describe the scene around you in a few sentences.',
            systemPrompt:
                'You are a warm companion in a roleplay. '
                '$kRussianContentDirective',
            maxLength: 500,
            temperature: 0.7,
          ),
        )
        .join();
    final text = reply.trim();
    expect(
      text.length,
      greaterThanOrEqualTo(200),
      reason: 'reply too short to judge: $text',
    );
    final letters = text.replaceAll(RegExp(r'[^\p{L}]', unicode: true), '');
    final cyrillic = letters.replaceAll(RegExp(r'[^а-яА-ЯёЁ]'), '');
    expect(
      cyrillic.length,
      greaterThanOrEqualTo(letters.length ~/ 2),
      reason: 'reply is not Russian-dominant: $text',
    );
  }, timeout: const Timeout(Duration(minutes: 3)));
}

// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:front_porch_ai/services/localized_message.dart';
import 'package:front_porch_ai/services/character_gen_service.dart';
import 'package:front_porch_ai/services/llm_service.dart';
import 'package:front_porch_ai/services/image/civitai_errors.dart';
import 'package:front_porch_ai/services/image/civitai_jobs.dart';
import 'package:front_porch_ai/services/remote_reachability.dart';
import 'package:front_porch_ai/services/web/util/json_response.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

class _EmptyLlm extends LLMService {
  @override
  bool get isReady => true;
  @override
  String get backendName => 'fixture';
  @override
  Stream<String> generateStream(GenerationParams params) => const Stream.empty();
}

void main() {
  test('character generation exposes typed progress and keeps legacy text', () async {
    final llm = _EmptyLlm();
    addTearDown(llm.dispose);
    final typed = <LocalizedMessage>[];
    final generated = CharacterGenService(llm, retryDelay: (_) => Duration.zero, onLocalizedStatus: typed.add);
    final legacy = <String>[];
    await generated.generateProfile(
      inputs: const GenRunInputs(name: 'Fixture', concept: 'Fixture'),
      onStatus: legacy.add,
    );
    expect(typed.first.code, 'creator.generating_profile');
    expect(typed.first.text, 'Generating character profile...');
    expect(typed.first.args, isEmpty);
    expect(legacy, isEmpty);
    final old = <String>[];
    await CharacterGenService(llm, retryDelay: (_) => Duration.zero).generateProfile(
      inputs: const GenRunInputs(name: 'Fixture', concept: 'Fixture'),
      onStatus: old.add,
    );
    expect(old.first, typed.first.text);
  });
  test('error serialization preserves descriptors from the operation', () async {
    final descriptor = LocalizedMessage('import.name_collision', 'name_collision');
    final response = JsonResponse.error(
      409,
      'name_collision',
      extra: {'status': 'name_collision', 'i18n': descriptor.forField('status')},
      localized: descriptor,
    );
    final body = jsonDecode(await response.readAsString()) as Map;
    expect(body['status'], 'name_collision');
    expect(body['i18n']['status']['code'], 'import.name_collision');
    expect(body['i18n']['error']['code'], 'import.name_collision');
  });
  test('download job includes localized failure and its original machine code', () {
    final job = CivitaiJob(id: 'test', account: 'local', name: 'model')
      ..failure = CivitaiFailure.hashMismatch
      ..state = CivitaiJobState.failed;
    final body = job.toJson();
    expect(body['code'], 'hash_mismatch');
    expect(body['error'], contains('checksum'));
    expect(body['i18n'], {
      'error': {'code': 'civitai.hash_mismatch', 'args': {}},
    });
  });
  test('registry codes are unique and follow the wire format', () async {
    final registry = await File('docs/localization-api-codes.md').readAsString();
    final codes = RegExp(r'^\| `([^`]+)`', multiLine: true).allMatches(registry).map((match) => match[1]!).toList();
    expect(codes, isNotEmpty);
    expect(codes.toSet().length, codes.length);
    expect(codes.every((code) => RegExp(r'^[a-z][a-z0-9_]*\.[a-z][a-z0-9_]*$').hasMatch(code)), isTrue);
  });
  test('serializes a descriptor without changing the existing error', () async {
    final response = JsonResponse.tooManyRequests(
      'wait',
      retryAfterSeconds: 30,
      localized: LocalizedMessage('auth.rate_limited', 'wait', args: {'retryAfterSeconds': 30}),
    );
    final body = jsonDecode(await response.readAsString()) as Map<String, dynamic>;
    expect(response.statusCode, 429);
    expect(response.headers['retry-after'], '30');
    expect(body['error'], 'wait');
    expect(body['retryAfter'], 30);
    expect(body['i18n']['error'], {
      'code': 'auth.rate_limited',
      'args': {'retryAfterSeconds': 30},
    });
  });

  test('validates codes and argument values and does not label content', () async {
    expect(() => LocalizedMessage('Bad code', ''), throwsArgumentError);
    expect(() => LocalizedMessage('test.invalid', '', args: {'value': double.infinity}), throwsArgumentError);
    expect(() => LocalizedMessage('test.invalid', '', args: {'value': <String>[]}), throwsArgumentError);
    final response = JsonResponse.ok({'data': 'generated content'});
    expect(jsonDecode(await response.readAsString()), {'data': 'generated content'});
  });
  test('provider result uses HTTP status even when error text says success', () async {
    final client = MockClient((_) async => http.Response('{"error":"not a success"}', 400));
    addTearDown(client.close);
    final result = await pingRemoteModels(apiUrl: 'https://example.test', apiKey: 'key', client: client);
    expect(result.ok, isFalse);
    expect(result.message, contains('not a success'));
    expect(result.localizedMessage.code, 'backend.connection_failed');
    expect(result.localizedMessage.args, isEmpty);
  });
}

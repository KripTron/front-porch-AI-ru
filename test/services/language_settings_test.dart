// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:flutter_test/flutter_test.dart';
import 'dart:convert';
import 'dart:io';
import 'package:front_porch_ai/services/atomic_prefs_store.dart';
import 'package:front_porch_ai/services/storage/settings/language_settings.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'a failed atomic write restores the prior value and can be retried',
    () async {
      final root = await Directory.systemTemp.createTemp(
        'language_failed_write_',
      );
      final file = File('${root.path}/prefs.json');
      final key = LanguageSettings().k('interface_language');
      await file.writeAsString(jsonEncode({'flutter.$key': 'en'}));
      SharedPreferences.setMockInitialValues({});
      var attempts = 0;
      SharedPreferencesStorePlatform.instance = AtomicPrefsStore(
        () async => file,
        rename: (tmp, target) async {
          if (++attempts <= 5) {
            throw const FileSystemException('simulated failure');
          }
          await tmp.rename(target);
        },
      );
      addTearDown(() async {
        SharedPreferences.setMockInitialValues({});
        await root.delete(recursive: true);
      });
      final prefs = await SharedPreferences.getInstance();
      var notifications = 0;
      final settings = LanguageSettings()
        ..initializeBase(prefs, () => notifications++)
        ..load();
      await expectLater(settings.setInterfaceLanguage('ru'), throwsStateError);
      expect(settings.interfaceLanguage, 'en');
      expect(prefs.getString(key), 'en');
      expect(notifications, 0);
      await settings.setInterfaceLanguage('ru');
      expect(settings.interfaceLanguage, 'ru');
      expect(prefs.getString(key), 'ru');
      expect(notifications, 1);
    },
  );

  test('concurrent field writes retain both values', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final settings = LanguageSettings()..initializeBase(prefs, () {});
    await Future.wait([
      settings.setInterfaceLanguage('ru'),
      settings.setSpeechRecognitionLanguage('auto'),
    ]);
    expect(settings.interfaceLanguage, 'ru');
    expect(settings.speechRecognitionLanguage, 'auto');
    expect(prefs.get(settings.k('interface_language')), 'ru');
    expect(prefs.get(settings.k('speech_recognition_language')), 'auto');
  });

  test('concurrent writes to the same field commit in order', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final observed = <String>[];
    late final LanguageSettings settings;
    settings = LanguageSettings()
      ..initializeBase(prefs, () => observed.add(settings.interfaceLanguage));
    await Future.wait([
      settings.setInterfaceLanguage('ru'),
      settings.setInterfaceLanguage('en'),
    ]);
    expect(observed, ['ru', 'en']);
    expect(settings.interfaceLanguage, 'en');
    expect(prefs.getString(settings.k('interface_language')), 'en');
  });

  test('partial updates validate the whole object before writing', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final settings = LanguageSettings()..initializeBase(prefs, () {});
    for (final invalid in [
      null,
      'ru',
      {'interfaceLanguage': null},
      {'interfaceLanguage': 'auto'},
      {'unknown': 'en'},
    ]) {
      expect(LanguageSettings.validateUpdate(invalid), isNotNull);
    }
    await expectLater(
      settings.update({
        'interfaceLanguage': 'ru',
        'speechRecognitionLanguage': 'bad',
      }),
      throwsArgumentError,
    );
    expect(settings.interfaceLanguage, 'en');
    expect(prefs.get(settings.k('interface_language')), isNull);
    await settings.update({'speechRecognitionLanguage': 'auto'});
    expect(settings.toJson(), {
      'interfaceLanguage': 'en',
      'generatedContentLanguage': 'en',
      'speechRecognitionLanguage': 'auto',
    });
  });

  test(
    'missing, malformed and unsupported values independently default to English',
    () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final settings = LanguageSettings()..initializeBase(prefs, () {});
      await prefs.setInt(settings.k('interface_language'), 42);
      await prefs.setString(settings.k('generated_content_language'), 'xx');
      await prefs.setString(settings.k('speech_recognition_language'), 'auto');
      settings.load();
      expect(settings.interfaceLanguage, 'en');
      expect(settings.generatedContentLanguage, 'en');
      expect(settings.speechRecognitionLanguage, 'auto');
    },
  );

  test(
    'choices persist independently and invalid writes are rejected',
    () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      var notifications = 0;
      final settings = LanguageSettings()
        ..initializeBase(prefs, () => notifications++);
      await settings.setInterfaceLanguage('ru');
      await settings.setGeneratedContentLanguage('en');
      await settings.setSpeechRecognitionLanguage('auto');
      expect(notifications, 3);
      final reloaded = LanguageSettings()
        ..initializeBase(prefs, () {})
        ..load();
      expect(reloaded.interfaceLanguage, 'ru');
      expect(reloaded.generatedContentLanguage, 'en');
      expect(reloaded.speechRecognitionLanguage, 'auto');
      await expectLater(
        settings.setInterfaceLanguage('auto'),
        throwsArgumentError,
      );
      expect(prefs.get(settings.k('interface_language')), 'ru');
      expect(notifications, 3);
    },
  );
}

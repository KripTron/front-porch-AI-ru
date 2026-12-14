// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:flutter/foundation.dart';
import 'package:front_porch_ai/services/localized_message.dart';

import 'settings_base.dart';

/// Persisted language choices. Unsupported or malformed values fall back to English.
class LanguageSettings with SettingsBase {
  String _interfaceLanguage = 'en';
  String _generatedContentLanguage = 'en';
  String _speechRecognitionLanguage = 'en';
  Future<void> _pendingWrite = Future.value();

  String get interfaceLanguage => _interfaceLanguage;
  String get generatedContentLanguage => _generatedContentLanguage;
  String get speechRecognitionLanguage => _speechRecognitionLanguage;

  Map<String, String> toJson() => {
    'interfaceLanguage': interfaceLanguage,
    'generatedContentLanguage': generatedContentLanguage,
    'speechRecognitionLanguage': speechRecognitionLanguage,
  };

  static String? validateUpdate(Object? value) => validateMessage(value)?.text;

  static LocalizedMessage? validateMessage(Object? value) {
    if (value is! Map) {
      return LocalizedMessage(
        'settings.language_object_required',
        'languageSettings must be an object',
      );
    }
    const allowed = {
      'interfaceLanguage': {'en', 'ru'},
      'generatedContentLanguage': {'en', 'ru'},
      'speechRecognitionLanguage': {'en', 'ru', 'auto'},
    };
    for (final entry in value.entries) {
      final options = allowed[entry.key];
      if (options == null ||
          entry.value is! String ||
          !options.contains(entry.value)) {
        return LocalizedMessage(
          'settings.invalid_language_field',
          'Invalid languageSettings field: ${entry.key}',
        );
      }
    }
    return null;
  }

  Future<void> update(Map<dynamic, dynamic> values) async {
    final error = validateUpdate(values);
    if (error != null) throw ArgumentError(error);
    if (values.containsKey('interfaceLanguage')) {
      await setInterfaceLanguage(values['interfaceLanguage'] as String);
    }
    if (values.containsKey('generatedContentLanguage')) {
      await setGeneratedContentLanguage(
        values['generatedContentLanguage'] as String,
      );
    }
    if (values.containsKey('speechRecognitionLanguage')) {
      await setSpeechRecognitionLanguage(
        values['speechRecognitionLanguage'] as String,
      );
    }
  }

  void load() {
    _interfaceLanguage = _read('interface_language', const {'en', 'ru'});
    _generatedContentLanguage = _read('generated_content_language', const {
      'en',
      'ru',
    });
    _speechRecognitionLanguage = _read('speech_recognition_language', const {
      'en',
      'ru',
      'auto',
    });
  }

  String _read(String key, Set<String> allowed) {
    final value = prefs?.get(k(key));
    return value is String && allowed.contains(value) ? value : 'en';
  }

  Future<void> setInterfaceLanguage(String value) => _write(
    'interface_language',
    value,
    const {'en', 'ru'},
    () => _interfaceLanguage = value,
  );
  Future<void> setGeneratedContentLanguage(String value) => _write(
    'generated_content_language',
    value,
    const {'en', 'ru'},
    () => _generatedContentLanguage = value,
  );
  Future<void> setSpeechRecognitionLanguage(String value) => _write(
    'speech_recognition_language',
    value,
    const {'en', 'ru', 'auto'},
    () => _speechRecognitionLanguage = value,
  );

  Future<void> _write(
    String key,
    String value,
    Set<String> allowed,
    void Function() apply,
  ) {
    if (!allowed.contains(value)) {
      return Future.error(ArgumentError.value(value, key));
    }
    final write = _pendingWrite.then((_) async {
      final store = prefs;
      final storedKey = k(key);
      final previous = store?.get(storedKey);
      try {
        if (store != null && !await store.setString(storedKey, value)) {
          throw StateError('Could not save $key');
        }
      } catch (_) {
        if (store != null) {
          try {
            // Both SharedPreferences and AtomicPrefsStore cache writes before
            // persistence. Restore the old cached value so their retry cannot
            // commit a choice that the caller was told had failed.
            final restored = switch (previous) {
              null => await store.remove(storedKey),
              final String v => await store.setString(storedKey, v),
              final bool v => await store.setBool(storedKey, v),
              final int v => await store.setInt(storedKey, v),
              final double v => await store.setDouble(storedKey, v),
              final List<String> v => await store.setStringList(storedKey, v),
              _ => false,
            };
            if (!restored) {
              debugPrint(
                '[LanguageSettings] Could not persist rollback for $key',
              );
            }
          } catch (error) {
            debugPrint(
              '[LanguageSettings] Could not roll back preferences: $error',
            );
          }
        }
        rethrow;
      }
      apply();
      notify();
    });
    _pendingWrite = write.catchError((Object _) {});
    return write;
  }
}

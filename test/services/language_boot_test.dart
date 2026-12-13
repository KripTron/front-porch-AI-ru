// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/services/storage/settings/language_settings.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Paths extends PathProviderPlatform {
  _Paths(this.root);
  final String root;
  @override
  Future<String?> getApplicationDocumentsPath() async => root;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  test(
    'boot preferences are available immediately and survive initialization',
    () async {
      final root = await Directory.systemTemp.createTemp('language_boot_');
      final oldPaths = PathProviderPlatform.instance;
      PathProviderPlatform.instance = _Paths(root.path);
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final key = LanguageSettings().k('interface_language');
      await prefs.setString(key, 'ru');
      final storage = StorageService(bootPrefs: prefs);
      addTearDown(() async {
        storage.dispose();
        PathProviderPlatform.instance = oldPaths;
        await root.delete(recursive: true);
      });
      expect(storage.languageSettings.interfaceLanguage, 'ru');
      await storage.languageSettings.setInterfaceLanguage('en');
      await storage.initialized;
      expect(storage.languageSettings.interfaceLanguage, 'en');
      expect(prefs.getString(key), 'en');
    },
  );
}

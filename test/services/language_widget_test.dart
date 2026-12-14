// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:front_porch_ai/l10n/app_localizations.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/services/storage/settings/language_settings.dart';
import 'package:front_porch_ai/ui/pages/home/home_page_chrome.dart';
import 'package:front_porch_ai/ui/settings/tabs/general_tab/language_settings_card.dart';
import 'package:front_porch_ai/ui/widgets/sidebar.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Paths extends PathProviderPlatform {
  _Paths(this.root);
  final String root;
  @override
  Future<String?> getApplicationDocumentsPath() async => root;
}

void main() {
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
  testWidgets('changing language preserves a draft and updates the controls', (
    tester,
  ) async {
    final root = (await tester.runAsync(
      () => Directory.systemTemp.createTemp('language_widget_'),
    ))!;
    final storage = StorageService.sandbox(root.path);
    addTearDown(() async {
      storage.dispose();
      await root.delete(recursive: true);
    });
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: storage,
        child: Consumer<StorageService>(
          builder: (context, storage, _) => MaterialApp(
            locale: Locale(storage.languageSettings.interfaceLanguage),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(
              body: Column(children: [TextField(), LanguageSettingsCard()]),
            ),
          ),
        ),
      ),
    );
    await tester.enterText(find.byType(TextField), 'Черновик');
    await tester.tap(find.byType(DropdownButton<String>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Русский').last);
    await tester.pumpAndSettle();
    expect(find.text('Язык интерфейса'), findsOneWidget);
    expect(find.text('Черновик'), findsOneWidget);
    expect(storage.languageSettings.interfaceLanguage, 'ru');
    expect(storage.languageSettings.generatedContentLanguage, 'en');
  });

  testWidgets('home empty library renders Russian chrome under the ru locale', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ru'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: HomeEmptyLibrary(
            onImportCards: () {},
            onBulkImport: () {},
            onImportByaf: () {},
          ),
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Начните с создания нового персонажа!'), findsOneWidget);
    expect(find.text('Создать нового'), findsOneWidget);
    expect(find.text('Импортировать карточку'), findsOneWidget);
  });

  testWidgets('sidebar labels are Russian under the ru locale', (tester) async {
    late List<String> labels;
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ru'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) {
            labels = Sidebar.labelsFor(context);
            return const SizedBox();
          },
        ),
      ),
    );
    await tester.pump();
    expect(labels[0], 'Главная');
    expect(labels[1], 'Студия изображений');
    expect(labels[7], 'Настройки');
  });
}

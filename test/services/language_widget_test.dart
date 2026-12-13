// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:front_porch_ai/l10n/app_localizations.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/ui/settings/tabs/general_tab/language_settings_card.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('changing language preserves a draft and updates the controls', (
    tester,
  ) async {
      final root = (await tester.runAsync(() => Directory.systemTemp.createTemp('language_widget_')))!;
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
}

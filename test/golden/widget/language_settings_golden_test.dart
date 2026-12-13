// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

@Tags(['golden'])
@TestOn('linux')
library;

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:front_porch_ai/l10n/app_localizations.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/ui/settings/tabs/general_tab/language_settings_card.dart';
import 'package:front_porch_ai/ui/theme/theme.dart';
import 'package:provider/provider.dart';
import '../support/golden_app.dart';

const _themes = <GoldenTheme>[
  (theme: AppThemeId.midnight, brightness: Brightness.light),
  (theme: AppThemeId.midnight, brightness: Brightness.dark),
];

Future<void> _capture(WidgetTester tester, String locale) async {
  final root = await tester.runAsync(
    () => Directory.systemTemp.createTemp('language_golden_'),
  );
  final storage = StorageService.sandbox(root!.path);
  addTearDown(() async {
    storage.dispose();
    await root.delete(recursive: true);
  });
  await expectThemedGoldens(
    tester,
    group: 'language_settings',
    name: locale,
    surface: const Size(640, 380),
    themes: _themes,
    child: ChangeNotifierProvider.value(
      value: storage,
      child: Builder(
        builder: (context) => Localizations.override(
          context: context,
          locale: Locale(locale),
          delegates: AppLocalizations.localizationsDelegates,
          child: const LanguageSettingsCard(),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('English language settings in the production theme', (
    tester,
  ) async {
    await _capture(tester, 'en');
    expect(find.byType(LanguageSettingsCard), findsOneWidget);
    expect(find.byType(DropdownButton<String>), findsNWidgets(3));
  });
  testWidgets('Russian language settings in the production theme', (
    tester,
  ) async {
    await _capture(tester, 'ru');
    expect(find.byType(LanguageSettingsCard), findsOneWidget);
    expect(find.byType(DropdownButton<String>), findsNWidgets(3));
  });
}

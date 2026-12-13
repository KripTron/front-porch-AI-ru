// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';

void main() {
  test('Flutter catalogs contain matching message keys and metadata', () async {
    final en =
        jsonDecode(await File('lib/l10n/app_en.arb').readAsString())
            as Map<String, dynamic>;
    final ru =
        jsonDecode(await File('lib/l10n/app_ru.arb').readAsString())
            as Map<String, dynamic>;
    Set<String> keys(Map<String, dynamic> catalog) =>
        catalog.keys.where((key) => !key.startsWith('@@')).toSet();
    expect(keys(en), keys(ru));
    for (final key in keys(en).where((key) => key.startsWith('@'))) {
      expect(en[key], ru[key], reason: key);
    }
  });

  test('Russian plurals and formatting follow the chosen locale', () async {
    await initializeDateFormatting('ru');
    final forms = [1, 2, 5, 11, 21]
        .map(
          (n) => Intl.plural(
            n,
            one: 'one',
            few: 'few',
            many: 'many',
            other: 'other',
            locale: 'ru',
          ),
        )
        .toList();
    expect(forms, ['one', 'few', 'many', 'many', 'one']);
    expect(
      NumberFormat.decimalPattern('ru').format(1234.5),
      matches(RegExp(r'1\D234,5')),
    );
    final date = DateTime.utc(2026, 12, 13, 17, 5);
    expect(DateFormat('dd.MM.yyyy', 'ru').format(date), '13.12.2026');
    expect(DateFormat('HH:mm', 'ru').format(date), '17:05');
  });
}

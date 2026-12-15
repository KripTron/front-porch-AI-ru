// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// A second, plain read of a skip line: the one span it counts out ("eight
// hours", "2 weeks"). It never moves the clock. When it disagrees with the
// skip reader, the pop-up asks which one the player meant (#629: "slept
// eight hours and woke up" read as "the next morning"). Do not grow it into
// a parser: a line it cannot count is simply not checked.

import 'package:front_porch_ai/utils/utils.dart' show stripQuotedSpeech;

const Map<String, int> _numberWords = {
  'a': 1,
  'an': 1,
  'one': 1,
  'two': 2,
  'three': 3,
  'four': 4,
  'five': 5,
  'six': 6,
  'seven': 7,
  'eight': 8,
  'nine': 9,
  'ten': 10,
  'eleven': 11,
  'twelve': 12,
  'fifteen': 15,
  'twenty': 20,
  'thirty': 30,
  'forty': 40,
  'forty-five': 45,
  'fifty': 50,
  'ninety': 90,
};

const Map<String, int> _unitMinutes = {
  'minute': 1,
  'hour': 60,
  'day': 24 * 60,
  'week': 7 * 24 * 60,
  'fortnight': 14 * 24 * 60,
  'month': 30 * 24 * 60,
  'year': 365 * 24 * 60,
};

const Map<String, int> _numberWordsRu = {
  'а': 1,
  'ан': 1,
  'один': 1,
  'одна': 1,
  'одно': 1,
  'два': 2,
  'две': 2,
  'три': 3,
  'четыре': 4,
  'пять': 5,
  'шесть': 6,
  'семь': 7,
  'восемь': 8,
  'девять': 9,
  'десять': 10,
  'одиннадцать': 11,
  'двенадцать': 12,
  'пятнадцать': 15,
  'двадцать': 20,
  'тридцать': 30,
  'сорок': 40,
  'шестьдесят': 60,
  'девяносто': 90,
  'сто': 100,
};

const Map<String, int> _unitMinutesRu = {
  'минуту': 1,
  'минута': 1,
  'минут': 1,
  'минуте': 1,
  'час': 60,
  'часа': 60,
  'часов': 60,
  'часу': 60,
  'секунду': 0,
  'секунда': 0,
  'секунд': 0,
  'сутки': 24 * 60,
  'суток': 24 * 60,
  'день': 24 * 60,
  'дня': 24 * 60,
  'дней': 24 * 60,
  'днём': 24 * 60,
  'днем': 24 * 60,
  'неделя': 7 * 24 * 60,
  'недели': 7 * 24 * 60,
  'неделю': 7 * 24 * 60,
  'месяц': 30 * 24 * 60,
  'месяца': 30 * 24 * 60,
  'месяцу': 30 * 24 * 60,
  'год': 365 * 24 * 60,
  'года': 365 * 24 * 60,
  'году': 365 * 24 * 60,
  'лет': 365 * 24 * 60,
};

// \b is ASCII-only in Dart, so the Russian read uses explicit boundaries.
final RegExp _spanRu = RegExp(
  r'(?:^|[^\p{L}\p{N}_])(\d+|' + _numberWordsRu.keys.join('|') +
      r')\s+(час|часа|часов|часу|минут|минуту|минута|минуте|секунд|секунду|секунда|'
      r'сутки|суток|дня|день|дней|днём|днем|неделя|недели|неделю|месяц|месяца|месяцу|'
      r'год|года|году|лет)(?:[^\p{L}\p{N}_]|$)',
  unicode: true,
);

final RegExp _span = RegExp(r'\b(\d+|' + _numberWords.keys.join('|') + r')\s+(minute|hour|day|week|fortnight|month|year)s?\b', caseSensitive: false);

int? countedSkipMinutes(String line) {
  final cleaned = stripQuotedSpeech(line);
  final spans = [..._span.allMatches(cleaned), ..._spanRu.allMatches(cleaned)];
  if (spans.length != 1) return null;
  final m = spans.single;
  final word = m.group(1)!.toLowerCase();
  final n = int.tryParse(word) ?? _numberWords[word] ?? _numberWordsRu[word];
  final unit = _unitMinutes[m.group(2)!.toLowerCase()] ?? _unitMinutesRu[m.group(2)!.toLowerCase()];
  if (n == null || unit == null || n <= 0) return null;
  return n * unit;
}

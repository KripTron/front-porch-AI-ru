// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// The wide net in front of the skip reader. It only decides whether a
// line is worth one model call, so it errs wide on purpose: a false alarm
// costs a call that answers "no skip", and the reader, not this list,
// decides what the line means. Do not grow it into a parser.

import 'package:front_porch_ai/utils/utils.dart' show stripQuotedSpeech;

const String _part =
    r'(?:dawn|morning|late\s+morning|noon|midday|afternoon|evening|dusk|'
    r'night|midnight|day|week|month|year)';

final RegExp _timeish = RegExp(
  r'\b(?:'
  r'(?:min|mins|minutes?|hours?|hrs?|days|nights|weeks?|fortnights?|'
  r'months?|years?|decades?)|'
  r'skip\w*|fast.?forward\w*|later|time\s+pass\w*|some\s+time|'
  r'sleep\w*|slept|asleep|naps?|napp\w+|wake|wakes|woke|waking|'
  r'awaken\w*|overnight|bedtime|tomorrow|dawn|daybreak|sunrise|'
  r'(?:next|following|until|till|by|to|in\s+the)\s+(?:the\s+)?'
  '$_part'
  r')\b',
  caseSensitive: false,
);

// The Russian half of the net. Dart's \b is ASCII-only, so the boundaries
// are explicit character classes; «часто» or a stem inside a word must not
// fire, and quoted speech is already stripped above. The net errs wide on
// purpose: a false alarm costs one reader call that answers "no skip".
final RegExp _timeishRu = RegExp(
  r'(?:^|[^\p{L}\p{N}_])('
  r'минут[ауеы]?|секунд[ауеы]?|час(?:а|ов|у|ам|ы)?|'
  r'сутки|суток|дн(?:я|ь|ей|ём|ем|и|й)?|недел[яиеюь]|месяц[ауеы]?|год[ауы]?|лет|'
  r'ночь|ночью|ночи|полноч[ьи]|утро|утра|утром|утры|'
  r'рассвет\p{L}{0,3}|вечер\p{L}{0,3}|завтра|послезавтра|поутру|поутром|'
  r'спл[юи]|спал|спала|спали|спать|спим|сон|сны|сну|'
  r'уснул\p{L}{0,3}|заснул\p{L}{0,3}|прос[ну]+л\p{L}{0,3}|просып\p{L}{0,5}|пробужд\p{L}{0,5}'
  r')(?:[^\p{L}\p{N}_]|$)|'
  r'(?:^|[^\p{L}\p{N}_])(?:через|спустя)\s+(?:[^\s]+\s+){0,2}?'
  r'(?:час|часа|часов|часу|часам|минут|минуту|минута|минуте|секунд|секунду|секунда|'
  r'сутки|суток|дня|день|дней|днём|днем|неделя|недели|неделю|месяц|месяца|месяцу|'
  r'год|года|году|лет)(?:[^\p{L}\p{N}_]|$)|'
  r'(?:^|[^\p{L}\p{N}_])(?:следующ|след)\w{0,4}\s+'
  r'(?:день|дня|дней|утро|утра|вечер|вечера|ночь|ночью|недел[яею]|месяц[аеу]|год[ау])(?:[^\p{L}\p{N}_]|$)',
  unicode: true,
);

final RegExp _clockTime = RegExp(r'\b\d{1,2}(?::\d{2})\s*(?:am|pm)?\b|\b\d{1,2}\s*(?:am|pm)\b', caseSensitive: false);

bool mightSkipTime(String line) {
  final narration = stripQuotedSpeech(line);
  return _timeish.hasMatch(narration) || _timeishRu.hasMatch(narration) || _clockTime.hasMatch(narration);
}

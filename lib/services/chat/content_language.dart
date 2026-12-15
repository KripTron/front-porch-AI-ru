// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// The single source of the content-language directive. The setting steers
// only the main reply prompt; every background call keeps its English
// instructions and English-keyed parsing (docs/localization-research.md §5).

const String kRussianContentDirective =
    'Respond in Russian. Write your entire reply in Russian, '
    'including narration, thoughts and dialogue. Keep character names unchanged.';

/// '' for 'en' and anything else: existing profiles keep their original
/// prompts byte-for-byte. Only 'ru' appends.
String contentLanguageDirective(String code) =>
    code == 'ru' ? kRussianContentDirective : '';

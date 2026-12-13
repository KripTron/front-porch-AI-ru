// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:flutter/material.dart';
import 'package:front_porch_ai/l10n/strings.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:provider/provider.dart';

class LanguageSettingsCard extends StatefulWidget {
  const LanguageSettingsCard({super.key});

  @override
  State<LanguageSettingsCard> createState() => _LanguageSettingsCardState();
}

class _LanguageSettingsCardState extends State<LanguageSettingsCard> {
  bool _saving = false;
  bool _error = false;

  Future<void> _save(Future<void> Function() write) async {
    setState(() {
      _saving = true;
      _error = false;
    });
    try {
      await write();
    } catch (_) {
      if (mounted) setState(() => _error = true);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = stringsOf(context);
    final settings = context.watch<StorageService>().languageSettings;
    Widget row(
      String title,
      String value,
      Future<void> Function(String) save, {
      bool automatic = false,
      bool pendingSupport = false,
    }) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: Text(title)),
            Semantics(
              label: title,
              child: DropdownButton<String>(
                value: value,
                items: [
                  const DropdownMenuItem(value: 'en', child: Text('English')),
                  const DropdownMenuItem(value: 'ru', child: Text('Русский')),
                  if (automatic)
                    DropdownMenuItem(
                      value: 'auto',
                      child: Text(l10n.automatic),
                    ),
                ],
                onChanged: _saving
                    ? null
                    : (value) {
                        if (value != null) _save(() => save(value));
                      },
              ),
            ),
          ],
        ),
        if (pendingSupport) Text(l10n.languageSupportPending),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.language, style: Theme.of(context).textTheme.titleSmall),
        row(
          l10n.interfaceLanguage,
          settings.interfaceLanguage,
          settings.setInterfaceLanguage,
        ),
        row(
          l10n.generatedContentLanguage,
          settings.generatedContentLanguage,
          settings.setGeneratedContentLanguage,
          pendingSupport: true,
        ),
        row(
          l10n.speechRecognitionLanguage,
          settings.speechRecognitionLanguage,
          settings.setSpeechRecognitionLanguage,
          automatic: true,
          pendingSupport: true,
        ),
        if (_saving) Text(l10n.saving),
        if (_error) Text(l10n.saveError),
      ],
    );
  }
}

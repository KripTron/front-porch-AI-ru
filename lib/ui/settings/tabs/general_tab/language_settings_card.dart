// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:flutter/material.dart';
import 'package:front_porch_ai/l10n/strings.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/ui/theme/app_colors.dart';
import 'package:front_porch_ai/ui/widgets/widgets.dart' show StyledDropdown;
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
    final dividerColor = AppColors.borderOf(context).withValues(alpha: 0.5);
    final titleStyle = TextStyle(
      color: AppColors.textPrimary(context),
      fontSize: 14,
      fontWeight: FontWeight.w600,
    );
    final noteStyle = TextStyle(
      color: AppColors.textSecondary(context),
      fontSize: 12,
      height: 1.45,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 460;
        final dropdownWidth = isNarrow ? constraints.maxWidth : 220.0;

        Widget dropdown(
          String title,
          String value,
          Future<void> Function(String) save,
          bool automatic,
        ) {
          return Semantics(
            label: title,
            child: StyledDropdown<String>(
              width: dropdownWidth,
              value: value,
              items: [
                const DropdownMenuItem(value: 'en', child: Text('English')),
                const DropdownMenuItem(value: 'ru', child: Text('Русский')),
                if (automatic)
                  DropdownMenuItem(value: 'auto', child: Text(l10n.automatic)),
              ],
              onChanged: _saving
                  ? null
                  : (value) {
                      if (value != null) _save(() => save(value));
                    },
            ),
          );
        }

        Widget row(
          String title,
          String value,
          Future<void> Function(String) save, {
          bool automatic = false,
          bool pendingSupport = false,
        }) {
          final note = pendingSupport
              ? <Widget>[
                  const SizedBox(height: 2),
                  Text(l10n.languageSupportPending, style: noteStyle),
                ]
              : <Widget>[];
          final child = isNarrow
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: titleStyle),
                    ...note,
                    const SizedBox(height: 8),
                    dropdown(title, value, save, automatic),
                  ],
                )
              : Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, style: titleStyle),
                          ...note,
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    dropdown(title, value, save, automatic),
                  ],
                );
          // Same vertical breathing room as SpellCheckLanguageRow so the
          // language rows' top/bottom spacing matches every other settings
          // row instead of sitting flush against the dividers.
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: child,
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.language, style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: 8),
            row(
              l10n.interfaceLanguage,
              settings.interfaceLanguage,
              settings.setInterfaceLanguage,
            ),
            Divider(height: 1, thickness: 1, color: dividerColor),
            row(
              l10n.generatedContentLanguage,
              settings.generatedContentLanguage,
              settings.setGeneratedContentLanguage,
              pendingSupport: true,
            ),
            Divider(height: 1, thickness: 1, color: dividerColor),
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
      },
    );
  }
}

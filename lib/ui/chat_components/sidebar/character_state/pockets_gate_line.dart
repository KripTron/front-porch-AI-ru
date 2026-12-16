// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// This file is part of Front Porch AI.
//
// Front Porch AI is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// Front Porch AI is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with Front Porch AI. If not, see <https://www.gnu.org/licenses/>.

import 'package:flutter/material.dart';

import 'package:front_porch_ai/l10n/strings.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/ui/theme/app_colors.dart';
import 'package:front_porch_ai/ui/widgets/identity_chip_lists.dart' show pocketsEnabledOf;
import 'package:front_porch_ai/ui/widgets/warm_dialog.dart';

class PocketsGateLine extends StatelessWidget {
  const PocketsGateLine({super.key, required this.chat, required this.characterId, required this.characterName, this.compact = false});

  final ChatService chat;
  final String characterId;
  final String characterName;

  final bool compact;

  Future<void> _confirmOff(BuildContext context) async {
    final l10n = stringsOf(context);
    final named = characterName.trim();
    final whose = named.isEmpty ? l10n.pocketsNameFallbackLower : "$named’s";
    final confirmed = await showWarmDialog<bool>(
      context,
      title: named.isEmpty ? l10n.pocketsGateTitleNoName : l10n.pocketsGateTitleWeb(named),
      icon: Icons.inventory_2_outlined,
      destructive: true,
      content: WarmDialogText(
        l10n.pocketsGateBodyDesktop(whose),
      ),
      actions: [
        Builder(builder: (ctx) => warmDialogCancel(ctx, label: l10n.pocketsGateNoKeep, value: false)),
        Builder(
          builder: (ctx) => warmDialogConfirm(ctx, label: l10n.pocketsGateYesOff, onPressed: () => Navigator.of(ctx).pop(true)),
        ),
      ],
    );
    if (confirmed != true || !context.mounted) return;
    await _write(false);
  }

  Future<void> _write(bool on) async {
    if (chat.isGroupMode) {
      await chat.setMemberPocketsEnabled(characterId, on);
    } else {
      await chat.setPocketsEnabled(on);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = stringsOf(context);
    final allowed = pocketsEnabledOf(context);
    final accent = AppColors.porchTerracottaOf(context);
    final on = chat.pocketsSwitchFor(characterId);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.inventory_2_outlined, size: 14, color: allowed ? accent : AppColors.textTertiary(context)),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                l10n.pocketsWardrobeLabel,
                style: TextStyle(
                  fontSize: compact ? 11 : 12,
                  fontWeight: FontWeight.w600,
                  color: allowed ? AppColors.textPrimary(context) : AppColors.textTertiary(context),
                ),
              ),
            ),
            SizedBox(
              height: 24,
              child: FittedBox(
                child: Switch(
                  value: on,
                  activeThumbColor: accent,
                  onChanged: !allowed || chat.isGenerating ? null : (val) => val ? _write(true) : _confirmOff(context),
                ),
              ),
            ),
          ],
        ),
        if (!allowed)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              l10n.pocketsGateOffDesktop,
              style: TextStyle(fontSize: 11, color: AppColors.textTertiary(context)),
            ),
          )
        else if (!on)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              characterName.trim().isEmpty
                  ? l10n.pocketsRetainedNoName
                  : l10n.pocketsRetainedNamed(characterName),
              style: TextStyle(fontSize: 11, color: AppColors.textTertiary(context)),
            ),
          ),
      ],
    );
  }
}

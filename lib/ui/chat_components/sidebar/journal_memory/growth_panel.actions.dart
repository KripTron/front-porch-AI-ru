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

import 'package:front_porch_ai/database/database.dart';
import 'package:front_porch_ai/l10n/strings.dart';
import 'package:front_porch_ai/services/chat/growth_boons_bogies.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/ui/theme/app_colors.dart';

import 'growth_panel.editor.dart';

class GrowthActionsRow extends StatelessWidget {
  final ChatService chatService;
  final String characterId;
  final String characterName;
  final Color accent;

  const GrowthActionsRow({super.key, required this.chatService, required this.characterId, required this.characterName, required this.accent});

  @override
  Widget build(BuildContext context) {
    final l10n = stringsOf(context);
    final busy = chatService.isGrowthPassRunning;
    return Padding(
      padding: const EdgeInsets.only(left: 12),
      child: Wrap(
        spacing: 0,
        runSpacing: 0,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          TextButton.icon(
            style: TextButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: busy ? null : () => chatService.forceGrowthPass(),
            icon: busy
                ? SizedBox(width: 12, height: 12, child: CircularProgressIndicator(strokeWidth: 2, color: accent))
                : Icon(Icons.refresh, size: 13, color: accent),
            label: Text(busy ? l10n.checkingEllipsis : l10n.growthCheckNow, style: TextStyle(fontSize: 11, color: accent)),
          ),
          TextButton.icon(
            style: TextButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: () => plantGrowthRing(context, chatService, characterId: characterId, characterName: characterName),
            icon: Icon(Icons.spa, size: 13, color: AppColors.iconSecondary(context)),
            label: Text(l10n.growthPlantRing, style: TextStyle(fontSize: 11, color: AppColors.textSecondary(context))),
          ),
          TextButton(
            style: TextButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            onPressed: () => confirmGrowthReset(context, chatService, characterId: characterId, characterName: characterName),
            child: Text(l10n.sidebarResetAction, style: TextStyle(fontSize: 11, color: AppColors.negativeAccentOf(context))),
          ),
          if (chatService.growthKitReplayAvailable && chatService.growthKitOffer == null)
            TextButton.icon(
              style: TextButton.styleFrom(
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 6),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              onPressed: chatService.offerGrowthKitAgain,
              icon: Icon(Icons.style_outlined, size: 13, color: AppColors.iconSecondary(context)),
              label: Text(l10n.growthSeedFromCard, style: TextStyle(fontSize: 11, color: AppColors.textSecondary(context))),
            ),
        ],
      ),
    );
  }
}

void showGrowthSettingsDialog(BuildContext context, StorageService storage) {
  final l10n = stringsOf(context);
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      backgroundColor: AppColors.cardOf(context),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Text(l10n.growthSettings, style: TextStyle(fontSize: 16, color: AppColors.textPrimary(context))),
      content: StatefulBuilder(
        builder: (context, setState) => SizedBox(
          width: 360,
          child: SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: storage.memorySettings.growthReviewFirst,
            activeTrackColor: AppColors.porchHoneyOf(context),
            title: Text(l10n.growthReviewFirst, style: TextStyle(fontSize: 13, color: AppColors.textPrimary(context))),
            subtitle: Text(
              l10n.growthOffDefault,
              style: TextStyle(fontSize: 11, color: AppColors.textTertiary(context)),
            ),
            onChanged: (v) async {
              await storage.memorySettings.setGrowthReviewFirst(v);
              setState(() {});
            },
          ),
        ),
      ),
      actions: [TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.recapDone))],
    ),
  );
}

Future<void> plantGrowthRing(BuildContext context, ChatService chatService, {required String characterId, required String characterName}) async {
  final l10n = stringsOf(context);
  final draft = await GrowthRingEditorDialog.show(context, title: l10n.growthPlantRingFor(characterName));
  if (draft == null) return;
  await chatService.plantGrowthRingFor(characterId, draft.$1, category: draft.$2);
}

Future<void> editGrowthRing(BuildContext context, ChatService chatService, GrowthRingData ring) async {
  final l10n = stringsOf(context);
  final draft = await GrowthRingEditorDialog.show(context, title: l10n.growthEditRing, initialContent: ring.content, initialCategory: ring.category);
  if (draft == null) return;
  final category = BoonsBogies.isBoonOrBogey(ring) ? ring.category : draft.$2;
  await chatService.editGrowthRing(ring, text: draft.$1, category: category);
}

Future<void> confirmGrowthReset(BuildContext context, ChatService chatService, {required String characterId, required String characterName}) async {
  final l10n = stringsOf(context);
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: AppColors.cardOf(ctx),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Text(l10n.growthResetConfirm(characterName), style: TextStyle(fontSize: 16, color: AppColors.textPrimary(ctx))),
      content: Text(
        l10n.growthResetBody,
        style: TextStyle(fontSize: 13, color: AppColors.textSecondary(ctx)),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: Text(l10n.cancel)),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: AppColors.negativeAccentOf(ctx)),
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(l10n.sidebarResetAction),
        ),
      ],
    ),
  );
  if (confirmed == true) {
    await chatService.resetGrowthFor(characterId, caller: 'desktop-reset');
  }
}

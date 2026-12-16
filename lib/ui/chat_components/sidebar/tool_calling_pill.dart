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
// but WITHOUT ANY WARRANTY, without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with Front Porch AI. If not, see <https://www.gnu.org/licenses/>.

import 'package:flutter/material.dart';

import 'package:front_porch_ai/l10n/strings.dart';
import 'package:front_porch_ai/services/chat/pass_support.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/ui/theme/app_colors.dart';
import 'sidebar_tokens.dart';

class ToolCallingPill extends StatelessWidget {
  final ChatService chatService;

  final Widget? dragHandle;

  const ToolCallingPill({super.key, required this.chatService, this.dragHandle});

  @override
  Widget build(BuildContext context) {
    final l10n = stringsOf(context);
    final testing = chatService.isTestingToolSupport;
    final support = chatService.toolCallSupport;
    final json = chatService.toolSupportJson;
    final preferText = json['preferText'] == true;
    final saved = json['saved'] == true;
    final paused = chatService.toolCallingPaused;

    final Color accent;
    final IconData icon;
    final String label;
    final String detail;
    if (testing) {
      accent = AppColors.porchHoneyOf(context);
      icon = Icons.build_circle_outlined;
      label = l10n.toolPillTesting;
      detail = l10n.toolPillDetailAsking;
    } else if (paused) {
      accent = AppColors.porchAmberOf(context);
      icon = Icons.pause_circle_outline;
      label = l10n.toolPillPaused;
      detail = l10n.toolPillEmptyRetry;
    } else if (support == ToolCallSupport.supported && preferText) {
      accent = AppColors.porchAmberOf(context);
      icon = Icons.check_circle_outline;
      label = l10n.toolPillSupportedJson;
      detail = l10n.toolPillDetailOff;
    } else {
      switch (support) {
        case ToolCallSupport.supported:
          accent = AppColors.bondHighOf(context);
          icon = Icons.check_circle;
          label = l10n.toolPillSupported;
          detail = saved ? l10n.toolPillSavedHint : l10n.toolPillDetailNative;
        case ToolCallSupport.unsupported:
          accent = AppColors.taskAccentOf(context);
          icon = Icons.build_circle_outlined;
          label = l10n.toolPillUnsupported;
          detail = saved ? l10n.toolPillSavedHint : l10n.toolPillFallbackWorks;
        case ToolCallSupport.untested:
          accent = AppColors.textTertiary(context);
          icon = Icons.help_outline;
          label = l10n.toolPillNotTested;
          detail = l10n.toolPillUntestedHint;
      }
    }

    return Tooltip(
      message: l10n.toolPillTooltip,
      waitDuration: const Duration(milliseconds: 400),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(SidebarTokens.wellRadius),
          onTap: testing ? null : () => chatService.testToolCalling(),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            margin: const EdgeInsets.only(bottom: SidebarTokens.sectionGap),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(SidebarTokens.wellRadius),
              border: Border.all(color: accent.withValues(alpha: 0.45)),
            ),
            child: Row(
              children: [
                if (dragHandle != null) GestureDetector(behavior: HitTestBehavior.opaque, onTap: () {}, child: dragHandle!),
                const SizedBox(width: 8),
                if (testing)
                  SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: accent))
                else
                  Icon(icon, size: 16, color: accent),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: accent),
                      ),
                      Text(detail, style: TextStyle(fontSize: 10.5, color: AppColors.textTertiary(context))),
                    ],
                  ),
                ),
                Icon(Icons.refresh, size: 14, color: AppColors.iconSecondary(context)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

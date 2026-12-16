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
import 'package:front_porch_ai/services/chat/chat.dart' show kRagReceiptError, kRagReceiptNotOperational, kRagReceiptOk, kRagReceiptSkippedNoCues;
import 'package:front_porch_ai/ui/theme/theme.dart';
import 'package:front_porch_ai/ui/chat_components/chat_components.dart';

class RagReceiptView extends StatelessWidget {
  final Map<String, dynamic>? receipt;

  final ValueChanged<int>? onJumpToMessage;

  final Color accent;

  const RagReceiptView({super.key, required this.receipt, required this.onJumpToMessage, required this.accent});

  @override
  Widget build(BuildContext context) {
    final l10n = stringsOf(context);
    final r = receipt;
    final injected = (r?['injected'] as List?) ?? const [];
    final trimmed = (r?['budget_trimmed'] as num?)?.toInt() ?? 0;
    final deduped = (r?['journal_deduped'] as num?)?.toInt() ?? 0;
    final status = r?['status'] as String? ?? kRagReceiptOk;

    final String summary;
    if (r == null) {
      summary =
          l10n.receiptNothingScrolled;
    } else if (status == kRagReceiptError) {
      summary =
          l10n.receiptEngineError;
    } else if (status == kRagReceiptSkippedNoCues) {
      summary =
          l10n.receiptNoCues;
    } else if (status == kRagReceiptNotOperational) {
      summary =
          l10n.receiptNotOperationalDesktop;
    } else if (injected.isEmpty) {
      summary = l10n.receiptSearchedNothing + _countsSuffix(context, trimmed, deduped);
    } else {
      summary = l10n.receiptWovenIn(injected.length) + _countsSuffix(context, trimmed, deduped);
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 8),
      padding: SidebarTokens.wellPadding,
      decoration: BoxDecoration(
        color: AppColors.sunkenSurfaceOf(context),
        borderRadius: BorderRadius.circular(SidebarTokens.wellRadius),
        border: Border.all(color: AppColors.borderOf(context)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(summary, style: TextStyle(fontSize: 10, color: AppColors.textTertiary(context))),
          for (final line in injected)
            if (line is Map) _lineRow(context, line.cast<String, dynamic>()),
        ],
      ),
    );
  }

  static String _countsSuffix(BuildContext context, int trimmed, int deduped) {
    final l10n = stringsOf(context);
    final parts = [if (trimmed > 0) l10n.receiptSuffixTrimmed(trimmed), if (deduped > 0) l10n.receiptSuffixDeduped(deduped)];
    return parts.isEmpty ? '' : l10n.receiptCountsWrap(parts.join(', '));
  }

  Widget _lineRow(BuildContext context, Map<String, dynamic> line) {
    final l10n = stringsOf(context);
    final pos = (line['pos'] as num?)?.toInt();
    final day = (line['day'] as num?)?.toInt();
    final otherChat = line['other_chat'] == true;
    final preview = line['preview'] as String? ?? '';
    final stamp = otherChat
        ? l10n.receiptStampOtherChat
        : day != null
        ? l10n.dayLabel(day)
        : null;
    final canJump = !otherChat && pos != null && onJumpToMessage != null;

    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (stamp != null)
            Padding(
              padding: const EdgeInsets.only(right: 6, top: 1),
              child: Text(
                stamp,
                style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: accent),
              ),
            ),
          Expanded(child: ExpandableSidebarText(text: preview, maxLines: 4)),
          if (canJump)
            InkWell(
              onTap: () => onJumpToMessage!(pos),
              borderRadius: BorderRadius.circular(4),
              child: Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Icon(Icons.north_east, size: 11, color: AppColors.iconSecondary(context)),
              ),
            ),
        ],
      ),
    );
  }
}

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
import 'package:front_porch_ai/models/models.dart';
import 'package:front_porch_ai/services/chat/chat.dart' show GroupDynamics;
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/ui/theme/app_colors.dart';
import 'package:front_porch_ai/ui/theme/tier_colors.dart';
import 'package:front_porch_ai/ui/widgets/widgets.dart';

import 'character_state/tier_names.dart';
import 'porch_accordion.dart';

class GroupDynamicsSection extends StatelessWidget {
  const GroupDynamicsSection({super.key, required this.chat, required this.member, required this.initiallyExpanded, this.onExpansionChanged});

  final ChatService chat;
  final CharacterCard member;
  final bool initiallyExpanded;
  final ValueChanged<bool>? onExpansionChanged;

  static bool visibleFor(ChatService chat, CharacterCard? member) =>
      chat.isGroupMode && member != null && !member.isLite && chat.realismEnabledFor(chat.characterIdFor(member));

  static GroupDynamics readFor(ChatService chat, CharacterCard member) => GroupDynamics.of(
    focused: member,
    roster: chat.groupCharacters,
    relationships: chat.getRealismStateForGroupCharacter(member)?['relationships'] as Map<String, dynamic>?,
    idOf: chat.characterIdFor,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = stringsOf(context);
    final dynamics = readFor(chat, member);
    return PorchAccordion(
      id: 'group_dynamics',
      emoji: '🫂',
      title: l10n.groupDynamicsTitle,
      subtitle: member.name,
      accent: AppColors.porchHoneyOf(context),
      initiallyExpanded: initiallyExpanded,
      onExpansionChanged: onExpansionChanged,
      child: !dynamics.tracked
          ? Text(
              l10n.groupDynamicsTooSmall,
              style: TextStyle(fontSize: 11, color: AppColors.textTertiary(context)),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.groupDynamicsHowFeels(member.name), style: TextStyle(fontSize: 11, color: AppColors.textTertiary(context))),
                const SizedBox(height: 8),
                for (final f in dynamics.feelings)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: RealismProgressRow(
                      key: ValueKey('group-dynamics-${f.memberId}'),
                      label: f.name,
                      value: f.score,
                      tier: f.tier,
                      tierName: relationshipTierName(context, f.tierName),
                      color: TierColors.tierColor(context, f.tier),
                      icon: f.score < 0 ? Icons.heart_broken : Icons.favorite,
                      maxValue: f.target,
                      progress: f.progress,
                      tooltip: l10n.groupDynamicsBarTooltip(member.name, f.name),
                    ),
                  ),
              ],
            ),
    );
  }
}

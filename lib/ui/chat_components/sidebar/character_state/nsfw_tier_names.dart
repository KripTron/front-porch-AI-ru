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

import 'package:flutter/widgets.dart';
import 'package:front_porch_ai/l10n/strings.dart';

/// Maps the heat service's stable English tier names (`HeatMeter.tierName`)
/// to localized labels. An unknown name passes through unchanged.
String heatTierName(BuildContext context, String name) {
  final l = stringsOf(context);
  return switch (name) {
    'Cool' => l.heatTierCool,
    'Warming' => l.heatTierWarming,
    'Building' => l.heatTierBuilding,
    'Climbing' => l.heatTierClimbing,
    'Close' => l.heatTierClose,
    'On the edge' => l.heatTierOnTheEdge,
    _ => name,
  };
}

/// Maps the NSFW service's stable English arousal tier names
/// (`NsfwService.arousalTierLabel`) to localized labels. An unknown name
/// passes through unchanged.
String arousalTierName(BuildContext context, String name) {
  final l = stringsOf(context);
  return switch (name) {
    'Feverish' => l.arousalTierFeverish,
    'Ecstatic' => l.arousalTierEcstatic,
    'Overwhelming' => l.arousalTierOverwhelming,
    'Overcome' => l.arousalTierOvercome,
    'Intense' => l.arousalTierIntense,
    'Aroused' => l.arousalTierAroused,
    'Stimulated' => l.arousalTierStimulated,
    'Interested' => l.arousalTierInterested,
    'Aware' => l.arousalTierAware,
    'Noticed' => l.arousalTierNoticed,
    'Neutral' => l.arousalTierNeutral,
    'Disinterested' => l.arousalTierDisinterested,
    'Apathetic' => l.arousalTierApathetic,
    'Distant' => l.arousalTierDistant,
    'Cold' => l.arousalTierCold,
    'Rejected' => l.arousalTierRejected,
    'Repelled' => l.arousalTierRepelled,
    'Revolted' => l.arousalTierRevolted,
    'Abhorrent' => l.arousalTierAbhorrent,
    'Loathing' => l.arousalTierLoathing,
    'Deserted' => l.arousalTierDeserted,
    'Unknown' => l.arousalTierUnknown,
    _ => name,
  };
}
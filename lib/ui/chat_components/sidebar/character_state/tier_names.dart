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

/// Maps the relationship service's English tier name to a localized label.
///
/// The service returns stable English tier names (see relationship_tiers.dart).
/// Names shared across the bond and trust kinds (Devoted, Intimate, Close, …)
/// are identical between them, so a name→key switch is unambiguous. An unknown
/// name passes through unchanged.
String relationshipTierName(BuildContext context, String tierName) {
  final l = stringsOf(context);
  return switch (tierName) {
    'Devoted' => l.tierDevoted,
    'Enamored' => l.tierEnamored,
    'Inseparable' => l.tierInseparable,
    'Intimate' => l.tierIntimate,
    'Close' => l.tierClose,
    'Amiable' => l.tierAmiable,
    'Friendly' => l.tierFriendly,
    'Warm' => l.tierWarm,
    'Receptive' => l.tierReceptive,
    'Cordial' => l.tierCordial,
    'Neutral' => l.tierNeutral,
    'Reserved' => l.tierReserved,
    'Cool' => l.tierCool,
    'Unimpressed' => l.tierUnimpressed,
    'Annoyed' => l.tierAnnoyed,
    'Disliked' => l.tierDisliked,
    'Hostile' => l.tierHostile,
    'Adversarial' => l.tierAdversarial,
    'Disdain' => l.tierDisdain,
    'Contempt' => l.tierContempt,
    'Vitriolic' => l.tierVitriolic,
    'Soulmate / Devoted' => l.tierSoulmateDevoted,
    'Life Partner' => l.tierLifePartner,
    'Deeply Attached' => l.tierDeeplyAttached,
    'Disappointed' => l.tierDisappointed,
    'Fractured' => l.tierFractured,
    'Broken Trust' => l.tierBrokenTrust,
    'Deep Resentment' => l.tierDeepResentment,
    'Blind Trust' => l.tierBlindTrust,
    'Implicit Trust' => l.tierImplicitTrust,
    'Deeply Trusting' => l.tierDeeplyTrusting,
    'Confident Trust' => l.tierConfidentTrust,
    'Trusting' => l.tierTrusting,
    'Leaning Positive' => l.tierLeaningPositive,
    'Warming' => l.tierWarming,
    'Cautious' => l.tierCautious,
    'Guarded' => l.tierGuarded,
    'Skeptical' => l.tierSkeptical,
    'Wary' => l.tierWary,
    'Suspicious' => l.tierSuspicious,
    'Distrustful' => l.tierDistrustful,
    'Paranoid' => l.tierParanoid,
    'Unknown' => l.tierUnknown,
    _ => tierName,
  };
}

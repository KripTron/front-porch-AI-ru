// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// The NSFW service and heat meter ship stable English tier names over the
// wire (chat_realism_read / chat_tools_snapshot). These mappers turn a name
// back into a localized label, the same way ChatSidebar's relationshipTierLabel
// does for bond/trust tiers. An unknown name passes through unchanged.

import { translate } from './language';

const HEAT_KEY_BY_NAME: Record<string, string> = {
  Cool: 'heatTierCool',
  Warming: 'heatTierWarming',
  Building: 'heatTierBuilding',
  Climbing: 'heatTierClimbing',
  Close: 'heatTierClose',
  'On the edge': 'heatTierOnTheEdge',
};

const AROUSAL_KEY_BY_NAME: Record<string, string> = {
  Feverish: 'arousalTierFeverish',
  Ecstatic: 'arousalTierEcstatic',
  Overwhelming: 'arousalTierOverwhelming',
  Overcome: 'arousalTierOvercome',
  Intense: 'arousalTierIntense',
  Aroused: 'arousalTierAroused',
  Stimulated: 'arousalTierStimulated',
  Interested: 'arousalTierInterested',
  Aware: 'arousalTierAware',
  Noticed: 'arousalTierNoticed',
  Neutral: 'arousalTierNeutral',
  Disinterested: 'arousalTierDisinterested',
  Apathetic: 'arousalTierApathetic',
  Distant: 'arousalTierDistant',
  Cold: 'arousalTierCold',
  Rejected: 'arousalTierRejected',
  Repelled: 'arousalTierRepelled',
  Revolted: 'arousalTierRevolted',
  Abhorrent: 'arousalTierAbhorrent',
  Loathing: 'arousalTierLoathing',
  Deserted: 'arousalTierDeserted',
  Unknown: 'arousalTierUnknown',
};

/** Heat is optional on the wire (absent on an older desktop); an absent name
 *  renders empty rather than "undefined". */
export function heatTierLabel(name: string | undefined): string {
  if (!name) return '';
  const key = HEAT_KEY_BY_NAME[name];
  return key ? translate(key) : name;
}

export function arousalTierLabel(name: string): string {
  const key = AROUSAL_KEY_BY_NAME[name];
  return key ? translate(key) : name;
}
// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// The director's tools on the web — the desktop Director panel's
// DirectorTools twin: cue who speaks next, quick beats, the pinned scene
// goal, the private whispers, and how long an auto-chat run goes. Cueing
// holds the member for the next turn (the cast chip's Next pill, same
// slot) — it fires nothing; only if the app has no queue wiring does the
// button fall back to the old `/speak <name>`. Beats send the note text
// the app provides, so the two lists never drift.

import { useState } from 'react';
import { useIntl } from 'react-intl';

export interface DirectorBeat {
  label: string;
  note: string;
}

export interface DirectorWhisper {
  id: string;
  name: string;
  text: string;
}

/** The auto-chat run lengths offered (0 = no limit), as on the desktop. */
export const TURN_BUDGET_CHOICES = [0, 3, 6, 10, 20];

export interface DirectorCueMember {
  id: string;
  name: string;
}

export function DirectorTools({
  members,
  hasUnavailableFacilitators = false,
  beats,
  goal,
  whispers,
  turnBudget,
  turnsLeft,
  busy,
  queuedMemberId = null,
  onCommand,
  onCueQueue,
  onGoal,
  onClearWhisper,
  onTurnBudget,
}: {
  members: DirectorCueMember[];
  hasUnavailableFacilitators?: boolean;
  beats: DirectorBeat[];
  goal: string;
  whispers: DirectorWhisper[];
  turnBudget: number;
  turnsLeft: number | null;
  busy: boolean;
  /** The member held for the next turn — their cue chip wears the filled
   *  state, and clicking it cancels. Null when nobody is held. */
  queuedMemberId?: string | null;
  onCommand: (text: string) => void;
  /** Hold (or release) a member for the next turn — the desktop's cue and
   *  the cast chip's Next pill, same slot. Absent = old `/speak` fallback. */
  onCueQueue?: (id: string, queue: boolean) => void;
  onGoal: (text: string) => void;
  onClearWhisper: (id: string) => void;
  onTurnBudget: (turns: number) => void;
}) {
  const intl = useIntl();
  const [goalDraft, setGoalDraft] = useState('');
  const queuedName = members.find((member) => member.id === queuedMemberId)?.name;
  const pinGoal = () => {
    const text = goalDraft.trim();
    if (!text) return;
    onGoal(text);
    setGoalDraft('');
  };
  return (
    <div className="director-tools">
      <div
        className="director-row"
        aria-label={queuedName ? intl.formatMessage({ id: 'directorCueHeld' }, { name: queuedName }) : intl.formatMessage({ id: 'directorCueLabel' })}
      >
        <span className="director-label">{intl.formatMessage({ id: 'directorCueShort' })}</span>
        {members.map(({ id, name }) => {
          const held = queuedMemberId === id;
          return (
            <button
              key={id}
              className={`chip${held ? ' on' : ''}`}
              disabled={busy}
              title={held ? intl.formatMessage({ id: 'directorCueHeldTitle' }) : intl.formatMessage({ id: 'directorCueHoldTitle' }, { name })}
              onClick={() =>
                onCueQueue ? onCueQueue(id, !held) : onCommand(`/speak ${name}`)
              }
            >
              {held ? `✓ ${name}` : name}
            </button>
          );
        })}
      </div>
      {hasUnavailableFacilitators && (
        <p className="director-hint">{intl.formatMessage({ id: 'directorFacilitatorsNote' })}</p>
      )}
      <div className="director-row" aria-label={intl.formatMessage({ id: 'directorQuickBeats' })}>
        <span className="director-label">{intl.formatMessage({ id: 'directorBeats' })}</span>
        {beats.map((b) => (
          <button key={b.label} className="chip" disabled={busy} onClick={() => onCommand(b.note)}>
            ⚡ {b.label}
          </button>
        ))}
      </div>
      {goal ? (
        <div className="director-pinned" role="note">
          <span>📌 {goal}</span>
          <button className="ghost small" aria-label={intl.formatMessage({ id: 'directorClearGoalTooltip' })} onClick={() => onGoal('')}>
            ✕
          </button>
        </div>
      ) : (
        <form
          className="director-row"
          onSubmit={(e) => {
            e.preventDefault();
            pinGoal();
          }}
        >
          <input
            className="director-goal-input"
            value={goalDraft}
            placeholder={intl.formatMessage({ id: 'directorGoalPlaceholder' })}
            aria-label={intl.formatMessage({ id: 'directorSceneGoal' })}
            onChange={(e) => setGoalDraft(e.target.value)}
          />
          <button type="submit" className="ghost small" disabled={!goalDraft.trim()}>
            {intl.formatMessage({ id: 'reviewActionPin' })}
          </button>
        </form>
      )}
      {whispers.map((w) => (
        <div key={w.id} className="director-pinned" role="note">
          <span>
            🤫 {w.name}: {w.text}
          </span>
          <button className="ghost small" aria-label={intl.formatMessage({ id: 'directorClearWhisperTooltip' }, { name: w.name })} onClick={() => onClearWhisper(w.id)}>
            ✕
          </button>
        </div>
      ))}
      {whispers.length === 0 && (
        <span className="director-hint">{intl.formatMessage({ id: 'directorWhisperHint' })}</span>
      )}
      <label className="director-row">
        <span className="director-label">{intl.formatMessage({ id: 'directorAutoChatRun' })}</span>
        <select
          value={TURN_BUDGET_CHOICES.includes(turnBudget) ? turnBudget : 0}
          aria-label={intl.formatMessage({ id: 'directorAutoChatRunAria' })}
          onChange={(e) => onTurnBudget(Number(e.target.value))}
        >
          {TURN_BUDGET_CHOICES.map((n) => (
            <option key={n} value={n}>
              {n === 0 ? intl.formatMessage({ id: 'directorNoLimit' }) : intl.formatMessage({ id: 'directorTurnsCount' }, { count: n })}
            </option>
          ))}
        </select>
        {turnsLeft != null && <span className="director-delay-value">{intl.formatMessage({ id: 'directorTurnsLeft' }, { count: turnsLeft })}</span>}
      </label>
    </div>
  );
}

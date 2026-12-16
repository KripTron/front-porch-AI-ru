// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Director Mode on the web — the desktop sidebar's Director card and the
// exit UNDO SnackBar. Stepping out and back in run through the same
// `/director` commands as the desktop button, so the goodbye, the greeting
// and the UNDO all come from ChatService.

import { useEffect, useState } from 'react';
import { DirectorTools, type DirectorBeat, type DirectorCueMember, type DirectorWhisper } from './DirectorTools';
import { useIntl } from 'react-intl';

export interface DirectorState {
  directing: boolean;
  autoPlay: boolean;
  /** False while directing with two characters left: one more exit would
   *  end Director Mode. Absent on older apps. */
  canRemoveMember?: boolean;
  /** The auto-chat delay in seconds, sent while directing. Absent on older
   *  apps, which then show no delay control. */
  delaySeconds?: number | null;
  /** The director's tools. Absent on older apps, which then show none. */
  beats?: DirectorBeat[];
  goal?: string;
  whispers?: DirectorWhisper[];
  turnBudget?: number;
  /** Turns left in the running or paused auto-chat, or null when unlimited. */
  turnsLeft?: number | null;
  /** Auto-chat is paused with turns left to resume. Absent on older apps. */
  autoPlayPaused?: boolean;
  /** Who a cue can call on (the desktop panel's list). */
  members?: string[];
  /** The narrator is writing a beat: a turn is running. */
  narrating?: boolean;
}

export interface ExitUndo {
  name: string;
  /** The user's own step out to direct, not a character leaving. */
  isUser: boolean;
}

/** Who the director note card is from: `ChatMessage.characterId`. */
export const DIRECTOR_CHARACTER_ID = '__director__';

/** How long the UNDO stays offered, as on the desktop. */
const UNDO_MS = 8000;

export function DirectorStrip({
  director,
  busy,
  onCommand,
  onAutoPlay,
  onPauseAutoPlay,
  onDelay,
  memberNames = [],
  cueMembers,
  hasUnavailableFacilitators = false,
  queuedName = null,
  queuedMemberId,
  onCueQueue,
  onGoal,
  onClearWhisper,
  onTurnBudget,
}: {
  director: DirectorState;
  busy: boolean;
  onCommand: (cmd: string) => void;
  /** True starts or resumes auto-chat; false stops it and ends the run. */
  onAutoPlay: (on: boolean) => void;
  /** Pauses auto-chat, keeping the run's turns for a resume. Without it,
   *  Pause stops. */
  onPauseAutoPlay?: () => void;
  onDelay: (seconds: number) => void;
  memberNames?: string[];
  cueMembers?: DirectorCueMember[];
  hasUnavailableFacilitators?: boolean;
  /** The member held for the next turn (cast chip / cue), passed to the
   *  tools so the cue chip shows the filled state. */
  queuedName?: string | null;
  queuedMemberId?: string | null;
  /** Hold (or release) a cue for the next turn — the cast chip's slot. */
  onCueQueue?: (id: string, queue: boolean) => void;
  onGoal?: (text: string) => void;
  onClearWhisper?: (id: string) => void;
  onTurnBudget?: (turns: number) => void;
}) {
  const intl = useIntl();
  const { directing, autoPlay, delaySeconds } = director;
  const paused = !autoPlay && director.autoPlayPaused === true;
  const left = director.turnsLeft;
  const turnBusy = busy || director.narrating === true;
  const [draft, setDraft] = useState<number | null>(null);
  const delay = draft ?? delaySeconds ?? null;
  const commit = () => {
    if (draft == null) return;
    onDelay(draft);
    setDraft(null);
  };
  return (
    <div className={`director-strip${directing ? ' directing' : ''}`}>
      {/* The desktop card (director_panel.dart): a header with the status
          pill, one line on what stepping out does, then the button. */}
      <div className="director-head">
        <span className="director-title">🎬 {intl.formatMessage({ id: 'directorTitle' })}</span>
        <span className="director-status">{directing ? intl.formatMessage({ id: 'directorPillDirecting' }) : intl.formatMessage({ id: 'directorPillInScene' })}</span>
      </div>
      <p className="director-blurb">
        {directing
          ? intl.formatMessage({ id: 'directorActiveHint' })
          : intl.formatMessage({ id: 'directorIdleHint' })}
      </p>
      {directing && (
        <button
          className="ghost small"
          onClick={() =>
            autoPlay ? (onPauseAutoPlay ?? (() => onAutoPlay(false)))() : onAutoPlay(true)
          }
          title={
            autoPlay
              ? intl.formatMessage({ id: 'directorPauseAutoChatTooltip' })
              : paused
              ? intl.formatMessage({ id: 'directorResumePausedTooltip' })
              : intl.formatMessage({ id: 'directorAutoChatStartTooltip' })
          }
        >
          {autoPlay
            ? `⏸ ${intl.formatMessage({ id: 'directorPauseAutoChat' })}`
            : paused
              ? left != null
                ? `▶ ${intl.formatMessage({ id: 'directorResumeAutoChatLeft' }, { turnsLeft: left })}`
                : `▶ ${intl.formatMessage({ id: 'directorResumeAutoChat' })}`
              : `▶ ${intl.formatMessage({ id: 'directorAutoChat' })}`}
        </button>
      )}
      {directing && (autoPlay || paused) && onPauseAutoPlay && (
        <button
          className="ghost small"
          onClick={() => onAutoPlay(false)}
          title={intl.formatMessage({ id: 'directorStopAutoChatTooltip' })}
        >
          ⏹ {intl.formatMessage({ id: 'directorStopAutoChat' })}
        </button>
      )}
      <button
        className="director-step"
        disabled={turnBusy}
        onClick={() => onCommand(directing ? '/director off' : '/director')}
        title={
          directing
            ? intl.formatMessage({ id: 'directorStepInTooltip' })
            : intl.formatMessage({ id: 'directorStepOutTooltip' })
        }
      >
        {directing ? intl.formatMessage({ id: 'directorStepBackIn' }) : intl.formatMessage({ id: 'stepOutOfChat' })}
      </button>
      {directing && delay != null && (
        <label className="director-delay">
          <span>{intl.formatMessage({ id: 'directorAutoChatDelay' })}</span>
          <input
            type="range"
            min={0.5}
            max={60}
            step={0.5}
            value={delay}
            aria-label={intl.formatMessage({ id: 'directorAutoChatDelayAria' })}
            onChange={(e) => setDraft(Number(e.target.value))}
            onPointerUp={commit}
            onKeyUp={commit}
            onBlur={commit}
          />
          <span className="director-delay-value">{delay.toFixed(1)}s</span>
        </label>
      )}
      {directing && director.beats && onGoal && onClearWhisper && onTurnBudget && (
        <DirectorTools
          members={cueMembers ?? (director.members ?? memberNames).map((name) => ({ id: name, name }))}
          hasUnavailableFacilitators={hasUnavailableFacilitators}
          beats={director.beats}
          goal={director.goal ?? ''}
          whispers={director.whispers ?? []}
          turnBudget={director.turnBudget ?? 0}
          turnsLeft={director.turnsLeft ?? null}
          busy={turnBusy}
          queuedMemberId={cueMembers ? queuedMemberId : queuedName}
          onCommand={onCommand}
          onCueQueue={onCueQueue}
          onGoal={onGoal}
          onClearWhisper={onClearWhisper}
          onTurnBudget={onTurnBudget}
        />
      )}
    </div>
  );
}

export function ExitUndoBar({ undo, onUndo }: { undo: ExitUndo | null; onUndo: () => void }) {
  const intl = useIntl();
  const key = undo ? `${undo.isUser}:${undo.name}` : null;
  const [hidden, setHiddenState] = useState<string | null>(readHiddenUndo);
  const setHidden = (k: string | null) => {
    setHiddenState(k);
    writeHiddenUndo(k);
  };
  useEffect(() => {
    if (!key) {
      setHiddenState(null);
      writeHiddenUndo(null);
      return;
    }
    if (readHiddenUndo() === key) return;
    const t = setTimeout(() => {
      setHiddenState(key);
      writeHiddenUndo(key);
    }, UNDO_MS);
    return () => clearTimeout(t);
  }, [key]);
  if (!undo || hidden === key) return null;
  return (
    <div className="undo-bar" role="status">
      <span>{undo.isUser ? intl.formatMessage({ id: 'directorYouSteppedOut' }) : intl.formatMessage({ id: 'directorMemberLeft' }, { name: undo.name })}</span>
      <button
        className="ghost small"
        onClick={() => {
          setHidden(key);
          onUndo();
        }}
      >
        {intl.formatMessage({ id: 'growthUndo' })}
      </button>
    </div>
  );
}

const HIDDEN_UNDO_KEY = 'fpai.exitUndoHidden';

function readHiddenUndo(): string | null {
  try {
    return sessionStorage.getItem(HIDDEN_UNDO_KEY);
  } catch {
    return null;
  }
}

function writeHiddenUndo(key: string | null) {
  try {
    if (key) sessionStorage.setItem(HIDDEN_UNDO_KEY, key);
    else sessionStorage.removeItem(HIDDEN_UNDO_KEY);
  } catch {
  }
}

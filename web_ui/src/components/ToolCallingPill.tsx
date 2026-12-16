// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// The "does my model support tool calling?" pill in the chat insight panel
// (drawer on phone, sidebar on desktop). Mirrors the desktop sidebar pill.

import { useEffect, useState } from 'react';
import { useIntl } from 'react-intl';
import { api } from '../api/client';

/** The current model's tool-calling verdict, as the chat state sends it. */
export type ToolSupport = {
  state: string;
  testing: boolean;
  preferText?: boolean;
  paused?: boolean;
  checked?: boolean;
  /** The answer was kept from an earlier run, not asked just now. */
  saved?: boolean;
};

/**
 * "Does my model support tool calling?" pill — desktop sidebar parity.
 * Green = native tool calls work (Realism/Journal/Growth use them), amber =
 * text fallback, neutral = not tested yet. Click to retest the live model;
 * the server also retests automatically on model/backend switches.
 */
export function ToolCallingPill({ support }: { support?: ToolSupport }) {
  const intl = useIntl();
  const [busy, setBusy] = useState(false);
  const [local, setLocal] = useState(support);
  useEffect(() => setLocal(support), [support]);
  if (!local) return null;
  const testing = busy || local.testing;
  const s = local.state;
  const skipped = s === 'supported' && !!local.preferText;
  const paused = !!local.paused;
  const saved = !!local.saved;
  const tone = testing
    ? 'busy'
    : paused || skipped
      ? 'warn'
      : s === 'supported'
        ? 'ok'
        : s === 'unsupported'
          ? 'warn'
          : 'idle';
  const label = testing
    ? intl.formatMessage({ id: 'toolPillTesting' })
    : paused
      ? intl.formatMessage({ id: 'toolPillPaused' })
      : skipped
        ? intl.formatMessage({ id: 'toolPillSupportedJson' })
        : s === 'supported'
          ? intl.formatMessage({ id: 'toolPillSupported' })
          : s === 'unsupported'
            ? intl.formatMessage({ id: 'toolPillUnsupported' })
            : intl.formatMessage({ id: 'toolPillNotTested' });
  const detail = testing
    ? intl.formatMessage({ id: 'toolPillDetailAsking' })
    : paused
      ? intl.formatMessage({ id: 'toolPillDetailEmpty' })
      : skipped
        ? intl.formatMessage({ id: 'toolPillDetailOff' })
        : s === 'supported'
          ? saved
            ? intl.formatMessage({ id: 'toolPillDetailSaved' })
            : intl.formatMessage({ id: 'toolPillDetailNative' })
          : s === 'unsupported'
            ? saved
              ? intl.formatMessage({ id: 'toolPillDetailSaved' })
              : intl.formatMessage({ id: 'toolPillDetailFallback' })
            : intl.formatMessage({ id: 'toolPillDetailClick' });
  const retest = async () => {
    setBusy(true);
    try {
      setLocal(await api.post<ToolSupport>('/api/chat/tool-test', {}));
    } catch {
      /* verdict refreshes with the next chat_updated anyway */
    }
    setBusy(false);
  };
  return (
    <button
      className={`tool-pill tool-pill-${tone}`}
      onClick={retest}
      disabled={testing}
      title={intl.formatMessage({ id: 'toolPillTitle' })}
    >
      <span className="tool-pill-dot" />
      <span className="tool-pill-text">
        <strong>{label}</strong>
        <span className="muted small">{detail}</span>
      </span>
      <span className="tool-pill-retest">↻</span>
    </button>
  );
}

// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Promises panel — web mirror of the desktop Journal's "Promises" tab
// (maintainer request 2026-08-04: promise cards were buried among the memory
// cards). Open commitments first with manual Kept/Broken resolution — the
// escape hatch when the automatic detection misses a fulfillment. Resolution
// routes through the same server-side applier as automatic detection, so the
// trust/bond effects apply identically. Group-aware: scoped to the focused
// participant like GrowthPanel/MilestonesPanel.

import { useCallback, useEffect, useState } from 'react';
import { useIntl } from 'react-intl';
import { api } from '../api/client';

interface PromiseRow {
  id: string;
  text: string;
  party: 'user' | 'char' | string;
  status: 'open' | 'kept' | 'broken' | string;
}
interface PromisesData {
  owner: string | null;
  ownerName: string | null;
  promises: PromiseRow[];
}

const STATUS_BADGE: Record<string, string> = {
  open: 'promiseBadgeOpen',
  kept: 'promiseBadgeKept',
  broken: 'promiseBadgeBroken',
};

export function PromisesPanel({
  focusedId,
  reloadKey,
}: {
  focusedId?: string | null;
  reloadKey: number;
}) {
  const intl = useIntl();
  const [data, setData] = useState<PromisesData | null>(null);
  const [busy, setBusy] = useState(false);
  const [note, setNote] = useState<string | null>(null);

  const load = useCallback(() => {
    const q = focusedId ? `?owner=${encodeURIComponent(focusedId)}` : '';
    api
      .get<PromisesData>(`/api/chat/tools/promises${q}`)
      .then(setData)
      .catch(() => setData({ owner: null, ownerName: null, promises: [] }));
  }, [focusedId]);

  useEffect(() => {
    load();
  }, [load, reloadKey]);

  const resolve = async (row: PromiseRow, kept: boolean) => {
    setBusy(true);
    setNote(null);
    try {
      const r = await api.post<{ ok: boolean }>('/api/chat/tools/promise-resolve', {
        owner: data?.owner,
        cardId: row.id,
        kept,
      });
      setNote(
        r.ok
          ? kept
            ? intl.formatMessage({ id: 'promiseMarkedKept' })
            : intl.formatMessage({ id: 'promiseMarkedBroken' })
          : intl.formatMessage({ id: 'promiseResolveBusy' }),
      );
      if (r.ok) load();
    } catch {
      setNote(intl.formatMessage({ id: 'promiseUnreachable' }));
    } finally {
      setBusy(false);
    }
  };

  const rows = data?.promises ?? [];
  if (data === null) return <p className="muted milestones-empty">{intl.formatMessage({ id: 'loadingEllipsis' })}</p>;
  if (rows.length === 0) {
    return (
      <p className="muted milestones-empty">
        {intl.formatMessage({ id: 'promiseEmpty' })}
      </p>
    );
  }

  return (
    <div className="promises-panel">
      {rows.map((row) => (
        <div key={row.id} className={`promise-row promise-${row.status}`}>
          <div className="promise-head">
            <span className={`promise-badge promise-badge-${row.status}`}>
              {STATUS_BADGE[row.status] ?? row.status}
            </span>
            <span className="muted small">
              {row.party === 'user' ? intl.formatMessage({ id: 'promiseYourWord' }) : intl.formatMessage({ id: 'promiseOwnerWord' }, { owner: data?.ownerName ?? intl.formatMessage({ id: 'promiseOwnerFallback' }) })}
            </span>
          </div>
          <div className="promise-text">{row.text}</div>
          {row.status === 'open' && (
            <div className="promise-actions">
              <button disabled={busy} onClick={() => void resolve(row, true)}>
                {intl.formatMessage({ id: 'promiseMarkKept' })}
              </button>
              <button disabled={busy} onClick={() => void resolve(row, false)}>
                {intl.formatMessage({ id: 'promiseMarkBroken' })}
              </button>
            </div>
          )}
        </div>
      ))}
      {note && <p className="muted milestones-empty">{note}</p>}
    </div>
  );
}

// Copyright (C) 2026 Front Porch AI — SPDX-License-Identifier: AGPL-3.0-or-later
//
// The per-chat lorebook manager (desktop "This Chat" sidebar section parity):
// lore that lives and dies with this one conversation. Loads the full-fidelity
// rows (opaque `ext` preserved), edits via the shared LoreEntriesEditor, and
// saves back through /api/chat/lorebook.

import { useEffect, useState } from 'react';
import { api } from '../api/client';
import { confirmDiscard, UnsavedPrompt } from '../hooks/useUnsavedChanges';
import { LoreEntriesEditor, type LoreEntry } from './LoreEntriesEditor';
import { useIntl } from 'react-intl';

export function ChatLorebookModal({ onClose }: { onClose: () => void }) {
  const intl = useIntl();
  const [entries, setEntries] = useState<LoreEntry[] | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [saving, setSaving] = useState(false);
  const [loaded, setLoaded] = useState('null');
  const dirty = JSON.stringify(entries) !== loaded;
  const dismiss = () => {
    if (confirmDiscard(dirty)) onClose();
  };

  useEffect(() => {
    api
      .get<{ entries: LoreEntry[] }>('/api/chat/lorebook')
      .then((r) => {
        setEntries(r.entries ?? []);
        setLoaded(JSON.stringify(r.entries ?? []));
      })
      .catch((e) => setError(e instanceof Error ? e.message : intl.formatMessage({ id: 'failedToLoad' })));
  }, [intl]);

  const save = async () => {
    if (entries == null) return;
    setSaving(true);
    try {
      await api.post('/api/chat/lorebook', { entries });
      onClose();
    } catch (e) {
      setError(e instanceof Error ? e.message : intl.formatMessage({ id: 'saveFailed' }));
      setSaving(false);
    }
  };

  return (
    <div className="drawer-backdrop center" onClick={dismiss}>
      <UnsavedPrompt dirty={dirty} />
      <div className="modal lore-chat-modal" onClick={(e) => e.stopPropagation()}>
        <h3>{intl.formatMessage({ id: 'chatLorebookModalTitle' })}</h3>
        <p className="muted small">
          {intl.formatMessage({ id: 'chatLorebookModalHint' })}
        </p>
        {error && <p className="danger small">{error}</p>}
        {entries == null ? (
          <p className="muted small">{intl.formatMessage({ id: 'loadingEllipsis' })}</p>
        ) : (
          <LoreEntriesEditor entries={entries} onChange={setEntries} />
        )}
        <div className="modal-actions">
          <button className="ghost" onClick={dismiss}>{intl.formatMessage({ id: 'cancel' })}</button>
          <button onClick={save} disabled={saving || entries == null}>
            {saving ? intl.formatMessage({ id: 'saving' }) : intl.formatMessage({ id: 'save' })}
          </button>
        </div>
      </div>
    </div>
  );
}

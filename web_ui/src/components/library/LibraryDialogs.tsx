// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Small, related modal dialogs for the library: a text prompt (create/rename
// folder), a confirm (delete), and a folder picker (move). They share the
// existing `drawer-backdrop center` + `modal` styling so there's no new modal
// shell.

import { useMemo, useState } from 'react';
import { useIntl } from 'react-intl';
import type { LibFolder } from '../../hooks/useLibrary';

export function PromptDialog({
  title,
  initial,
  confirmLabel,
  onConfirm,
  onClose,
}: {
  title: string;
  initial?: string;
  confirmLabel: string;
  onConfirm: (value: string) => void;
  onClose: () => void;
}) {
  const intl = useIntl();
  const message = (id: string, values?: Record<string, string | number | boolean>) => intl.formatMessage({ id }, values);
  const [value, setValue] = useState(initial ?? '');
  const submit = () => {
    const v = value.trim();
    if (!v) return;
    onConfirm(v);
    onClose();
  };
  return (
    <div className="drawer-backdrop center" onClick={onClose}>
      <div className="modal" onClick={(e) => e.stopPropagation()}>
        <div className="drawer-head">
          <span>{title}</span>
          <button className="link-btn" onClick={onClose}>
            {message('close')}
          </button>
        </div>
        <input
          className="search"
          autoFocus
          value={value}
          maxLength={100}
          onChange={(e) => setValue(e.target.value)}
          onKeyDown={(e) => {
            if (e.key === 'Enter') submit();
          }}
        />
        <div className="modal-actions">
          <button className="ghost" onClick={onClose}>
            {message('cancel')}
          </button>
          <button className="primary" disabled={!value.trim()} onClick={submit}>
            {confirmLabel}
          </button>
        </div>
      </div>
    </div>
  );
}

export function ConfirmDialog({
  title,
  message,
  confirmLabel,
  cancelLabel,
  danger,
  onConfirm,
  onClose,
}: {
  title: string;
  message: string;
  confirmLabel: string;
  cancelLabel?: string;
  danger?: boolean;
  onConfirm: () => void;
  onClose: () => void;
}) {
  const intl = useIntl();
  const msg = (id: string, values?: Record<string, string | number | boolean>) => intl.formatMessage({ id }, values);
  const cancelText = cancelLabel ?? msg('cancel');
  return (
    <div className="drawer-backdrop center" onClick={onClose}>
      <div className="modal" onClick={(e) => e.stopPropagation()}>
        <div className="drawer-head">
          <span>{title}</span>
          <button className="link-btn" onClick={onClose}>
            {msg('close')}
          </button>
        </div>
        <p className="muted dialog-msg">{message}</p>
        <div className="modal-actions">
          <button className="ghost" onClick={onClose}>
            {cancelText}
          </button>
          <button
            className={danger ? 'danger-btn' : 'primary'}
            onClick={() => {
              onConfirm();
              onClose();
            }}
          >
            {confirmLabel}
          </button>
        </div>
      </div>
    </div>
  );
}

/** Same-name import choice — desktop parity for issue #161 (single-file only). */
export function ImportNameCollisionDialog({
  cardName,
  existing,
  onKeepBoth,
  onReplace,
  onClose,
}: {
  cardName: string;
  existing: { id: string; name: string }[];
  onKeepBoth: () => void;
  onReplace: (id: string) => void;
  onClose: () => void;
}) {
  const intl = useIntl();
  const message = (id: string, values?: Record<string, string | number | boolean>) => intl.formatMessage({ id }, values);
  const [selectedId, setSelectedId] = useState(existing[0]?.id ?? '');
  const multi = existing.length > 1;
  return (
    <div className="drawer-backdrop center" onClick={onClose}>
      <div className="modal" onClick={(e) => e.stopPropagation()}>
        <div className="drawer-head">
          <span>{message('collisionTitle')}</span>
          <button className="link-btn" onClick={onClose}>
            {message('close')}
          </button>
        </div>
        <p className="muted dialog-msg">
          {multi
            ? message('collisionMulti', { count: existing.length, name: cardName })
            : message('collisionSingle', { name: cardName })}
        </p>
        {multi && (
          <div className="collision-pick" style={{ marginBottom: 12 }}>
            {existing.map((e) => (
              <label key={e.id} style={{ display: 'block', marginBottom: 6 }}>
                <input
                  type="radio"
                  name="import-replace-target"
                  checked={selectedId === e.id}
                  onChange={() => setSelectedId(e.id)}
                />{' '}
                {e.name}
                <span className="muted" style={{ marginLeft: 6, fontSize: 12 }}>
                  …{e.id.slice(-8)}
                </span>
              </label>
            ))}
          </div>
        )}
        <div className="modal-actions">
          <button className="ghost" onClick={onClose}>
            {message('cancel')}
          </button>
          <button className="ghost" onClick={onKeepBoth}>
            {message('keepBoth')}
          </button>
          <button
            className="primary"
            onClick={() => onReplace(selectedId || existing[0]?.id)}
          >
            {message('replaceExisting')}
          </button>
        </div>
      </div>
    </div>
  );
}

/**
 * The severe "type DELETE to confirm" gate for mass-destructive actions (bulk
 * character delete, delete-folder-with-characters) — web mirror of the desktop
 * TypeDeleteDialog. A plain confirm is too easy to click through when the blast
 * radius is 100+ characters and their chat histories, so the delete button
 * stays disabled until the keyword is typed exactly.
 */
export function TypeConfirmDialog({
  title,
  message,
  confirmLabel,
  keyword,
  onConfirm,
  onClose,
}: {
  title: string;
  message: string;
  confirmLabel: string;
  keyword?: string;
  onConfirm: () => void;
  onClose: () => void;
}) {
  const intl = useIntl();
  const msg = (id: string, values?: Record<string, string | number | boolean>) => intl.formatMessage({ id }, values);
  const [typed, setTyped] = useState('');
  const kw = keyword ?? msg('deleteKeyword');
  const matches = typed.trim() === kw;
  return (
    <div className="drawer-backdrop center" onClick={onClose}>
      <div className="modal danger-modal" onClick={(e) => e.stopPropagation()}>
        <div className="drawer-head">
          <span>⚠️ {title}</span>
          <button className="link-btn" onClick={onClose}>
            {msg('close')}
          </button>
        </div>
        <p className="muted dialog-msg">{message}</p>
        <label className="type-confirm-label">
          {msg('typeConfirmLabel', { keyword: kw })}
          <input
            className="search"
            autoFocus
            value={typed}
            placeholder={kw}
            onChange={(e) => setTyped(e.target.value)}
            onKeyDown={(e) => {
              if (e.key === 'Enter' && matches) {
                onConfirm();
                onClose();
              }
            }}
          />
        </label>
        <div className="modal-actions">
          <button className="ghost" onClick={onClose}>
            Cancel
          </button>
          <button
            className="danger-btn"
            disabled={!matches}
            onClick={() => {
              onConfirm();
              onClose();
            }}
          >
            {confirmLabel}
          </button>
        </div>
      </div>
    </div>
  );
}

interface FolderRow {
  folder: LibFolder;
  depth: number;
}

export interface PickerPersona {
  id: string;
  label: string;
  name: string;
  active: boolean;
  /** Who new chats start as; older apps don't send it. */
  default?: boolean;
}

/** Step 2 of "Start new chat": which persona walks into the scene. A fresh
 *  chat must never silently inherit the last one's persona, so this asks
 *  outright (the desktop context menu shows the same step). A Backyard
 *  import asks the same way: [recommendedId] badges the persona the chat
 *  names most, and [title] words a batch. */
export function PersonaPickerDialog({
  subject,
  personas,
  onPick,
  onClose,
  title,
  recommendedId,
}: {
  subject: string;
  personas: PickerPersona[];
  onPick: (personaId: string) => void;
  onClose: () => void;
  title?: string;
  recommendedId?: string | null;
}) {
  const intl = useIntl();
  const message = (id: string, values?: Record<string, string | number | boolean>) => intl.formatMessage({ id }, values);
  return (
    <div className="drawer-backdrop center" onClick={onClose}>
      <div className="modal" onClick={(e) => e.stopPropagation()}>
        <div className="drawer-head">
          <span>{title ?? message('personaPickTitle', { subject })}</span>
          <button className="link-btn" onClick={onClose}>
            {message('close')}
          </button>
        </div>
        <div className="move-list">
          {personas.map((p) => (
            <button key={p.id} className="move-row" onClick={() => onPick(p.id)}>
              <span aria-hidden>🧑</span> {p.label}
              {p.id === recommendedId && (
                <span className="persona-current">{message('badgeRecommended')}</span>
              )}
              {p.default && <span className="persona-current">{message('badgeDefault')}</span>}
            </button>
          ))}
          {personas.length === 0 && (
            <p className="muted dialog-msg">{message('noPersonas')}</p>
          )}
        </div>
      </div>
    </div>
  );
}

/** Move picker: a flat, depth-indented folder list plus a "No folder (root)"
 *  target. [excludeId] hides a folder from being moved into itself. */
export function MoveToFolderDialog({
  folders,
  onPick,
  onClose,
}: {
  folders: LibFolder[];
  onPick: (folderId: string | null) => void;
  onClose: () => void;
}) {
  const intl = useIntl();
  const message = (id: string, values?: Record<string, string | number | boolean>) => intl.formatMessage({ id }, values);
  const rows = useMemo<FolderRow[]>(() => {
    const byParent = new Map<string | null, LibFolder[]>();
    for (const f of folders) {
      const key = f.parentId ?? null;
      const list = byParent.get(key) ?? [];
      list.push(f);
      byParent.set(key, list);
    }
    for (const list of byParent.values()) {
      list.sort((a, b) => a.name.localeCompare(b.name));
    }
    const out: FolderRow[] = [];
    const walk = (parent: string | null, depth: number) => {
      for (const folder of byParent.get(parent) ?? []) {
        out.push({ folder, depth });
        walk(folder.id, depth + 1);
      }
    };
    walk(null, 0);
    return out;
  }, [folders]);

  return (
    <div className="drawer-backdrop center" onClick={onClose}>
      <div className="modal" onClick={(e) => e.stopPropagation()}>
        <div className="drawer-head">
          <span>{message('moveDialogTitle')}</span>
          <button className="link-btn" onClick={onClose}>
            {message('close')}
          </button>
        </div>
        <div className="move-list">
          <button className="move-row" onClick={() => onPick(null)}>
            <span aria-hidden>🏠</span> {message('moveNoFolderRoot')}
          </button>
          {rows.map(({ folder, depth }) => (
            <button
              key={folder.id}
              className="move-row"
              style={{ paddingLeft: 12 + depth * 16 }}
              onClick={() => onPick(folder.id)}
            >
              <span aria-hidden>📁</span> {folder.name}
            </button>
          ))}
          {rows.length === 0 && <p className="muted dialog-msg">{message('noFoldersYet')}</p>}
        </div>
      </div>
    </div>
  );
}

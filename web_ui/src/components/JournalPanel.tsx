// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Journal diary timeline — web mirror of the desktop Journal dialog
// (audit P2.12). Cards with pin/edit/retire, plant, check-now, and the
// review-first banner. Group-aware via focused participant id.

import { useCallback, useEffect, useState } from 'react';
import { useIntl } from 'react-intl';
import { api } from '../api/client';
import { editorOwner, type EditorOwner } from '../editorOwner';
import { JournalReviewModal } from './JournalReviewModal';
import { ExpandableText } from './ExpandableText';
import { confirmDiscard, UnsavedPrompt } from '../hooks/useUnsavedChanges';

export interface JournalCard {
  id: string;
  content: string;
  category: string;
  feeling?: string | null;
  intensity?: string | null;
  pinned: boolean;
  heat: number;
  storyDay?: number | null;
  receipts: number[];
}
interface JournalData {
  name: string;
  ownerId: string;
  passRunning: boolean;
  reviewPending?: number;
  cards: JournalCard[];
}

const CATEGORIES = ['about_user', 'about_us', 'moment', 'promise'];

function CardEditor({
  title,
  initialText = '',
  initialCategory = 'moment',
  initialFeeling = '',
  showCategory = true,
  onSave,
  onClose,
}: {
  title: string;
  initialText?: string;
  initialCategory?: string;
  initialFeeling?: string;
  showCategory?: boolean;
  onSave: (text: string, category: string, feeling: string) => void;
  onClose: () => void;
}) {
  const intl = useIntl();
  const startCategory = CATEGORIES.includes(initialCategory) ? initialCategory : 'moment';
  const [text, setText] = useState(initialText);
  const [category, setCategory] = useState(startCategory);
  const [feeling, setFeeling] = useState(initialFeeling);
  const dirty =
    text !== initialText || category !== startCategory || feeling !== initialFeeling;
  const dismiss = () => {
    if (confirmDiscard(dirty)) onClose();
  };
  return (
    <div className="drawer-backdrop center" onClick={dismiss}>
      <UnsavedPrompt dirty={dirty} />
      <div className="modal growth-editor" onClick={(e) => e.stopPropagation()}>
        <div className="drawer-head">
          <span>{title}</span>
          <button className="link-btn" onClick={dismiss}>{intl.formatMessage({ id: 'close' })}</button>
        </div>
        <textarea
          rows={3}
          autoFocus
          maxLength={400}
          placeholder={intl.formatMessage({ id: 'journalMemoryPlaceholder' })}
          value={text}
          onChange={(e) => setText(e.target.value)}
        />
        {showCategory && (
          <div className="growth-cat-row">
            {CATEGORIES.map((c) => (
              <button
                key={c}
                className={`growth-chip selectable cat-${c}${category === c ? ' selected' : ''}`}
                onClick={() => setCategory(c)}
              >
                {c.replace('_', ' ')}
              </button>
            ))}
          </div>
        )}
        <label className="field" style={{ marginTop: 8 }}>
          <span className="muted small">{intl.formatMessage({ id: 'journalFeelingLabel' })}</span>
          <input
            value={feeling}
            onChange={(e) => setFeeling(e.target.value)}
            placeholder={intl.formatMessage({ id: 'journalFeelingPlaceholder' })}
          />
        </label>
        <div className="modal-actions">
          <button onClick={dismiss}>{intl.formatMessage({ id: 'cancel' })}</button>
          <button
            className="primary"
            disabled={!text.trim()}
            onClick={() => onSave(text.trim(), category, feeling.trim())}
          >
            {intl.formatMessage({ id: 'save' })}
          </button>
        </div>
      </div>
    </div>
  );
}

export function JournalPanel({
  focusedId,
  reloadKey,
  onJumpToMessage,
}: {
  focusedId?: string | null;
  reloadKey: number;
  /** Receipt tap-to-jump: the card's `From message #N` pills seek the
   *  transcript, as the desktop diary's source lines do. */
  onJumpToMessage?: (index: number) => void;
}) {
  const intl = useIntl();
  const [d, setD] = useState<JournalData | null>(null);
  const [showReview, setShowReview] = useState(false);
  const [editor, setEditor] = useState<
    | { mode: 'plant'; owner: EditorOwner }
    | { mode: 'edit'; card: JournalCard; owner: EditorOwner }
    | null
  >(null);

  const q = focusedId ? `?participant=${encodeURIComponent(focusedId)}` : '';

  const load = useCallback(async () => {
    try {
      setD(await api.get<JournalData>(`/api/chat/tools/journal${q}`));
    } catch {
      /* no active chat */
    }
  }, [q]);

  useEffect(() => {
    void load();
  }, [load, reloadKey]);

  const act = (action: string, body: Record<string, unknown> = {}) =>
    void api
      .post<JournalData>(`/api/chat/tools/journal${q}`, { action, ...body })
      .then(setD)
      .catch(() => {});

  /** Save an open editor for the member it was opened for, not the one the
   *  sidebar follows to mid-edit. The list reloads for whoever is on screen
   *  now. */
  const saveFor = (owner: EditorOwner, action: string, body: Record<string, unknown> = {}) =>
    void api
      .post<JournalData>(`/api/chat/tools/journal${owner.q}`, { action, ...body })
      .then(() => load())
      .catch(() => {});

  if (!d || !d.ownerId) return null;

  const cardRow = (c: JournalCard) => (
    <div key={c.id} className="growth-ring">
      <div className="growth-ring-top">
        <span className={`growth-chip cat-${c.category}`}>
          {c.category.replace('_', ' ')}
        </span>
        {c.pinned && <span className="growth-pin" title={intl.formatMessage({ id: 'growthPinnedTooltip' })}>📌</span>}
        {c.feeling && <span className="muted small">{c.feeling}</span>}
        <span className="grow" />
        <button
          className="icon-btn"
          title={c.pinned ? intl.formatMessage({ id: 'growthUnpin' }) : intl.formatMessage({ id: 'growthPinNeverFades' })}
          onClick={() => act('pin', { cardId: c.id })}
        >
          {c.pinned ? '📍' : '📌'}
        </button>
        <button
          className="icon-btn"
          title={intl.formatMessage({ id: 'growthEditWording' })}
          onClick={() => setEditor({ mode: 'edit', card: c, owner: editorOwner(d.ownerId, d.name) })}
        >
          ✏️
        </button>
        <button
          className="icon-btn"
          title={intl.formatMessage({ id: 'journalRetireTooltip' })}
          onClick={() =>
            window.confirm(intl.formatMessage({ id: 'journalRetireConfirm' })) &&
            act('retire', { cardId: c.id })
          }
        >
          🗑️
        </button>
      </div>
      <ExpandableText text={c.content} lines={4} className="growth-ring-text" />
      <div className="growth-ring-meta">
        {c.storyDay != null && (
          <span className="muted small">{intl.formatMessage({ id: 'dayLabel' }, { day: c.storyDay })}</span>
        )}
        {c.receipts.slice(0, 3).map((p) => (
          <button
            key={p}
            className="growth-receipt"
            disabled={!onJumpToMessage}
            title={
              onJumpToMessage
                ? intl.formatMessage({ id: 'journalReceiptGo' }, { count: p + 1 })
                : intl.formatMessage({ id: 'journalReceiptFrom' }, { count: p + 1 })
            }
            onClick={() => onJumpToMessage?.(p)}
          >
            #{p + 1}
          </button>
        ))}
        {c.receipts.length > 3 && (
          <span className="muted small">+{c.receipts.length - 3}</span>
        )}
      </div>
    </div>
  );

  return (
    <div className="growth-panel">
      {(d.reviewPending ?? 0) > 0 && (
        <button className="growth-review-banner" onClick={() => setShowReview(true)}>
          📖 <strong>{intl.formatMessage({ id: 'journalUpdatesReady' })}</strong> — {intl.formatMessage({ id: 'journalProposalsWaiting' }, { count: d.reviewPending })}
        </button>
      )}
      {d.cards.length === 0 && (
        <p className="muted small">
          {intl.formatMessage({ id: 'journalEmpty' }, { name: d.name })}
        </p>
      )}
      {d.cards.map(cardRow)}
      <div className="tool-row growth-actions">
        <button className="small" disabled={d.passRunning} onClick={() => act('check')}>
          {d.passRunning ? intl.formatMessage({ id: 'checkingEllipsis' }) : intl.formatMessage({ id: 'growthCheckNow' })}
        </button>
        <button className="small" onClick={() => setEditor({ mode: 'plant', owner: editorOwner(d.ownerId, d.name) })}>
          {intl.formatMessage({ id: 'journalPlantMemory' })}
        </button>
      </div>
      {editor?.mode === 'plant' && (
        <CardEditor
          title={intl.formatMessage({ id: 'journalPlantIn' }, { name: editor.owner.name })}
          onClose={() => setEditor(null)}
          onSave={(text, category, feeling) => {
            saveFor(editor.owner, 'plant', { text, category, feeling: feeling || undefined });
            setEditor(null);
          }}
        />
      )}
      {editor?.mode === 'edit' && (
        <CardEditor
          title={intl.formatMessage({ id: 'journalEditMemoryFor' }, { name: editor.owner.name })}
          initialText={editor.card.content}
          initialCategory={editor.card.category}
          initialFeeling={editor.card.feeling ?? ''}
          showCategory={false}
          onClose={() => setEditor(null)}
          onSave={(text, _category, feeling) => {
            saveFor(editor.owner, 'edit', {
              cardId: editor.card.id,
              text,
              feeling: feeling || undefined,
            });
            setEditor(null);
          }}
        />
      )}
      {showReview && (
        <JournalReviewModal
          onClose={() => {
            setShowReview(false);
            void load();
          }}
        />
      )}
    </div>
  );
}

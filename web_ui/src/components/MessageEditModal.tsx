// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Fullscreen message editor for the web/mobile chat UI — desktop parity with
// lib/ui/dialogs/message_edit_dialog.dart. Thinking is edited in its own
// section (no raw <think> tags); the body uses the same RP dialogue/action
// coloring as the composer.

import {
  useCallback,
  useEffect,
  useLayoutEffect,
  useMemo,
  useRef,
  useState,
  type UIEvent,
} from 'react';
import { useIntl } from 'react-intl';
import { useBackDismiss } from '../hooks/useBackDismiss';
import { renderRpInline } from './rpText';
import { joinMessageEdit, splitMessageForEdit } from './messageEdit';

function coarsePointer(): boolean {
  return (
    typeof window.matchMedia === 'function' && window.matchMedia('(pointer: coarse)').matches
  );
}

export function MessageEditModal({
  initialText,
  showThinking = true,
  onCancel,
  onSave,
}: {
  initialText: string;
  /** False for the user's own messages: no Thinking section unless the
   *  stored text already carries some (never dropped on save). */
  showThinking?: boolean;
  onCancel: () => void;
  /** Rejects with a user-facing message when the desktop didn't take it. */
  onSave: (text: string) => Promise<void>;
}) {
  const intl = useIntl();
  const message = (id: string, values?: Record<string, string | number | boolean>) => intl.formatMessage({ id }, values);
  const initial = useMemo(() => splitMessageForEdit(initialText), [initialText]);
  const thinkingShown = showThinking || initial.thinking.length > 0;
  const [thinking, setThinking] = useState(initial.thinking);
  const [body, setBody] = useState(initial.body);
  const [thinkingOpen, setThinkingOpen] = useState(initial.thinking.length > 0);
  const backdropRef = useRef<HTMLDivElement>(null);
  const [saving, setSaving] = useState(false);
  const [saveError, setSaveError] = useState('');

  const joined = joinMessageEdit(thinking, body);
  const dirty =
    thinking.trim() !== initial.thinking || body !== initial.body;
  const charCount = joined.length;
  const dirtyRef = useRef(dirty);
  dirtyRef.current = dirty;
  const onCancelRef = useRef(onCancel);
  onCancelRef.current = onCancel;
  const overlayRef = useRef<HTMLDivElement>(null);

  const save = useCallback(async () => {
    if (saving) return;
    setSaving(true);
    setSaveError('');
    try {
      await onSave(joined);
    } catch (e) {
      setSaveError(e instanceof Error ? e.message : String(e));
      setSaving(false);
    }
  }, [saving, onSave, joined]);

  useLayoutEffect(() => {
    const el = overlayRef.current;
    const vv = window.visualViewport;
    if (!el || !vv) return;
    const apply = () => {
      el.style.setProperty('--fp-vvh', `${vv.height}px`);
      el.style.setProperty('--fp-vvw', `${vv.width}px`);
      el.style.setProperty('--fp-vv-top', `${vv.offsetTop}px`);
      el.style.setProperty('--fp-vv-left', `${vv.offsetLeft}px`);
    };
    apply();
    vv.addEventListener('resize', apply);
    vv.addEventListener('scroll', apply);
    window.addEventListener('scroll', apply);
    return () => {
      vv.removeEventListener('resize', apply);
      vv.removeEventListener('scroll', apply);
      window.removeEventListener('scroll', apply);
      el.style.removeProperty('--fp-vvh');
      el.style.removeProperty('--fp-vvw');
      el.style.removeProperty('--fp-vv-top');
      el.style.removeProperty('--fp-vv-left');
    };
  }, []);

  const requestCancel = useBackDismiss(
    'fpMessageEdit',
    () => onCancelRef.current(),
    () => {
      if (!dirtyRef.current) return true;
      return window.confirm(message('discardUnsaved'));
    },
  );

  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape') {
        e.preventDefault();
        requestCancel();
        return;
      }
      if (e.key === 'Enter' && (e.metaKey || e.ctrlKey)) {
        e.preventDefault();
        void save();
      }
    };
    window.addEventListener('keydown', onKey);
    return () => window.removeEventListener('keydown', onKey);
  }, [requestCancel, save]);

  const syncScroll = (e: UIEvent<HTMLTextAreaElement>) => {
    const b = backdropRef.current;
    if (b) {
      b.scrollTop = e.currentTarget.scrollTop;
      b.scrollLeft = e.currentTarget.scrollLeft;
    }
  };

  return (
    <div
      className="drawer-backdrop center msg-edit-overlay"
      ref={overlayRef}
      onClick={requestCancel}
    >
      <div
        className="modal msg-edit-modal"
        role="dialog"
        aria-label={message('editMessageTooltip')}
        onClick={(e) => e.stopPropagation()}
      >
        <div className="msg-edit-modal-head">
          <span className="msg-edit-modal-title">
            <span aria-hidden="true">✎</span> {message('editMessageTitle')}
          </span>
          <div className="msg-edit-modal-actions">
            <button type="button" className="ghost" onClick={requestCancel}>
              {message('cancel')}
            </button>
            <button
              type="button"
              className="primary"
              disabled={saving}
              onClick={() => void save()}
            >
              {saving ? message('saving') : message('save')}
            </button>
          </div>
        </div>
        {saveError && (
          <p className="error" role="alert">
            ⚠️ {saveError} {message('editChangesKept')}
          </p>
        )}

        {thinkingShown && (
          <button
            type="button"
            className="msg-edit-think-toggle"
            onClick={() => setThinkingOpen((v) => !v)}
          >
            <span>{thinkingOpen ? '▾' : '▸'} {message('thinkingToggle')}</span>
            {thinking.trim() ? (
              <span className="msg-edit-think-badge">{message('charCountShort', { count: thinking.trim().length })}</span>
            ) : (
              <span className="muted small">{message('editReasoningLabel')}</span>
            )}
          </button>
        )}
        <div className="msg-edit-scroll">
          {thinkingShown && thinkingOpen && (
            <textarea
              className="msg-edit-thinking"
              value={thinking}
              onChange={(e) => setThinking(e.target.value)}
              placeholder={message('reasoningPlaceholder')}
              rows={5}
              spellCheck
            />
          )}

          <label className="msg-edit-body-label">{message('messageLabel')}</label>
          <div className="msg-edit-body-area">
            <div className="msg-edit-backdrop" ref={backdropRef} aria-hidden="true">
              {renderRpInline(body.endsWith('\n') ? body : `${body}\n`, 'edit', false)}
            </div>
            <textarea
              className="msg-edit-body"
              value={body}
              onChange={(e) => setBody(e.target.value)}
              onScroll={syncScroll}
              placeholder={message('messagePlaceholder')}
              autoFocus={!coarsePointer()}
              spellCheck
            />
          </div>
        </div>

        <div className="msg-edit-modal-foot">
          <span className="muted small">
            {message('charCountLong', { count: charCount })}
            {dirty ? message('unsavedSuffix') : ''}
          </span>
          <span className="muted small">{message('editFooter')}</span>
        </div>
      </div>
    </div>
  );
}

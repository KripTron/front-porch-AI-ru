// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Growth Rings timeline — the web mirror of the desktop GrowthPanel
// (docs/design/boons-and-bogies.md; replaced the evolution review modal). Rings
// grouped by tier (Established / Developing / Emerging) with category chips,
// strength bars, and receipt pills; a collapsible Past section; Check now /
// Plant a ring / Reset actions; and the review banner (review-first mode,
// default OFF). Group-aware: every read/write is scoped to the focused
// participant, so a member's timeline is identical to a 1:1 timeline.

import { useCallback, useEffect, useRef, useState } from 'react';
import { useIntl } from 'react-intl';
import { api } from '../api/client';
import { editorOwner, type EditorOwner } from '../editorOwner';
import { GrowthReviewModal } from './GrowthReviewModal';
import { BogeyLinkLine } from './BogeyLinkLine';
import { ConfirmDialog } from './library/LibraryDialogs';
import { confirmDiscard, UnsavedPrompt } from '../hooks/useUnsavedChanges';

export interface GrowthRing {
  id: string;
  content: string;
  category: string;
  tier: 'emerging' | 'developing' | 'established';
  strength: number;
  pinned: boolean;
  retired: boolean;
  receipts: number[];
  /** 'boon' | 'bogey' | null — Boons & Bogies kind (additive). */
  kind?: 'boon' | 'bogey' | null;
  /** Novice / Skilled / Master for a boon or bogey; '' for ordinary rings. */
  bbTier?: '' | 'novice' | 'skilled' | 'master';
  advanceCount?: number;
  pressure?: number;
  cooldown?: number;
  seeded?: boolean;
  canUndo?: boolean;
  /** A bogey's live linked boon (phase 7); null when unlinked or gone. */
  linkedBoon?: { id: string; content: string; tier: string } | null;
}
interface GrowthData {
  name: string;
  ownerId: string;
  passRunning: boolean;
  hasLegacyBlob?: boolean;
  reviewPending?: number;
  /** Retroactive card-kit offer (ruling 13) — a chat fact, names the cast. */
  kitOffer?: { names: string[]; entryCount: number } | null;
  kitReplay?: boolean;
  rings: GrowthRing[];
}

const TIERS: Array<[GrowthRing['tier'], string]> = [
  ['established', 'growthTierEstablished'],
  ['developing', 'growthTierDeveloping'],
  ['emerging', 'growthTierEmerging'],
];
const CATEGORIES = ['trait', 'stance', 'habit', 'skill', 'scar', 'bogey'];

const TIER_LABEL: Record<string, string> = {
  novice: 'bbTierNovice',
  skilled: 'bbTierSkilled',
  master: 'bbTierMaster',
};

const CATEGORY_KEY: Record<string, string> = {
  trait: 'growthCatTrait',
  stance: 'growthCatStance',
  habit: 'growthCatHabit',
  skill: 'growthCatSkill',
  scar: 'growthCatScar',
  bogey: 'growthCatBogey',
};

type ConfirmCopy = {
  title: string;
  message: string;
  confirmLabel: string;
  cancelLabel?: string;
  danger?: boolean;
  then?: () => void;
};

/** The ring row's ⋯ menu. Closed until the button is pressed; a click
 *  outside or Escape puts it away. */
function RingMenu({
  label,
  items,
}: {
  label: string;
  items: { label: string; onSelect: () => void }[];
}) {
  const [open, setOpen] = useState(false);
  const root = useRef<HTMLDivElement>(null);
  useEffect(() => {
    if (!open) return;
    const onDown = (e: MouseEvent) => {
      if (!root.current?.contains(e.target as Node)) setOpen(false);
    };
    const onKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape') setOpen(false);
    };
    document.addEventListener('mousedown', onDown);
    document.addEventListener('keydown', onKey);
    return () => {
      document.removeEventListener('mousedown', onDown);
      document.removeEventListener('keydown', onKey);
    };
  }, [open]);
  return (
    <div className="growth-menu" ref={root}>
      <button
        type="button"
        className="link-btn"
        aria-label={label}
        aria-haspopup="menu"
        aria-expanded={open}
        onClick={() => setOpen((v) => !v)}
      >
        ⋯
      </button>
      {open && (
        <div className="growth-menu-pop" role="menu" aria-label={label}>
          {items.map((it) => (
            <button
              key={it.label}
              type="button"
              role="menuitem"
              onClick={() => {
                setOpen(false);
                it.onSelect();
              }}
            >
              {it.label}
            </button>
          ))}
        </div>
      )}
    </div>
  );
}

/** Small modal for planting/editing one ring (sentence + category). */
function RingEditor({
  title,
  initialText = '',
  initialCategory = 'trait',
  onSave,
  onClose,
}: {
  title: string;
  initialText?: string;
  initialCategory?: string;
  onSave: (text: string, category: string) => void;
  onClose: () => void;
}) {
  const intl = useIntl();
  const startCategory = CATEGORIES.includes(initialCategory) ? initialCategory : 'trait';
  const [text, setText] = useState(initialText);
  const [category, setCategory] = useState(startCategory);
  const dirty = text !== initialText || category !== startCategory;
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
          maxLength={200}
          placeholder={intl.formatMessage({ id: 'growthEditorPlaceholder' }, { user: '{{user}}' })}
          value={text}
          onChange={(e) => setText(e.target.value)}
        />
        <div className="growth-cat-row">
          {CATEGORIES.map((c) => (
            <button
              key={c}
              className={`growth-chip selectable cat-${c}${category === c ? ' selected' : ''}`}
              onClick={() => setCategory(c)}
            >
              {CATEGORY_KEY[c] ? intl.formatMessage({ id: CATEGORY_KEY[c] }) : c}
            </button>
          ))}
        </div>
        <div className="modal-actions">
          <button onClick={dismiss}>{intl.formatMessage({ id: 'cancel' })}</button>
          <button
            className="primary"
            disabled={!text.trim()}
            onClick={() => onSave(text.trim(), category)}
          >
            {intl.formatMessage({ id: 'save' })}
          </button>
        </div>
      </div>
    </div>
  );
}

/** One growth ring card. The Growth panel and the chat sidebar's Boons &
 *  Bogies line render the SAME markup (maintainer, 2026-11-23: no second,
 *  blander language for the same data). Omit `act`/`setEditor` on a
 *  read-only surface: the action buttons hide themselves. `boons` is the
 *  same owner's live boons — a bogey's link line picks from them. */
export function GrowthRingRow({
  ring,
  isPast,
  act,
  setEditor,
  boons = [],
  onJumpToMessage,
}: {
  ring: GrowthRing;
  isPast: boolean;
  boons?: GrowthRing[];
  act?: (action: string, body?: Record<string, unknown>) => void;
  setEditor?: (v: { mode: 'edit'; ring: GrowthRing } | null) => void;
  /** Receipt tap-to-jump. Absent leaves the pill as plain text, which is how
   *  a read-only surface shows it; the desktop card hides the tap the same
   *  way, so pass it wherever a transcript can be scrolled. */
  onJumpToMessage?: (index: number) => void;
}) {
  const intl = useIntl();
  const r = ring;
  const isBogey = r.kind === 'bogey';
  const isBoon = r.kind === 'boon';
  const chipClass = isBogey ? 'cat-bogey' : isBoon ? 'cat-boon' : `cat-${r.category}`;
  const chipText = isBogey
    ? intl.formatMessage({ id: 'bbChipBogey' })
    : isBoon
      ? intl.formatMessage({ id: 'bbChipBoon' })
      : r.category === 'archive'
        ? intl.formatMessage({ id: 'growthPreRingsChip' })
        : CATEGORY_KEY[r.category]
          ? intl.formatMessage({ id: CATEGORY_KEY[r.category] })
          : r.category;
  const meta: string[] = [];
  if (isBoon || isBogey) meta.push(intl.formatMessage({ id: TIER_LABEL[r.bbTier ?? ''] ?? 'bbTierNovice' }));
  if (r.seeded) meta.push(intl.formatMessage({ id: 'growthMetaKit' }));
  if (isBogey && (r.cooldown ?? 0) > 0) meta.push(intl.formatMessage({ id: 'growthMetaCooldown' }, { count: r.cooldown }));
  if (isBogey && (r.cooldown ?? 0) === 0) meta.push(`${r.pressure ?? 0}%`);
  const meter = isBogey ? Math.min(100, r.pressure ?? 0) / 100 : r.strength;
  const [confirm, setConfirm] = useState<ConfirmCopy | null>(null);
  const ask = (copy: ConfirmCopy, then: () => void) => setConfirm({ ...copy, then });
  const showMenu = act != null || setEditor != null;
  const pinLabel = r.pinned
    ? intl.formatMessage({ id: 'growthUnpin' })
    : isBoon || isBogey
      ? intl.formatMessage({ id: 'growthPinNeverFadesAlone' })
      : intl.formatMessage({ id: 'growthPinNeverFades' });
  return (
    <div
      key={r.id}
      className={`growth-ring${isBoon ? ' boon' : ''}${isBogey ? ' bogey' : ''}${r.tier === 'emerging' && !isPast ? ' emerging' : ''}${isPast ? ' past' : ''}`}
    >
      <div className="growth-ring-top">
        <span className={`growth-chip ${chipClass}`}>{chipText}</span>
        {meta.length > 0 && <span className="growth-bb-meta">{meta.join(' · ')}</span>}
        {r.pinned && <span className="growth-pin" title={intl.formatMessage({ id: 'growthPinnedTooltip' })}>📌</span>}
        <span className="grow" />
        {!isPast && r.canUndo && (
          <button
            className="link-btn growth-undo"
            title={intl.formatMessage({ id: 'growthUndoTooltip' })}
            onClick={() =>
              ask(
                {
                  title: intl.formatMessage({ id: 'growthUndoConfirmTitle' }),
                  message: intl.formatMessage({ id: 'growthUndoConfirmBody' }, { content: r.content }),
                  confirmLabel: intl.formatMessage({ id: 'growthUndo' }),
                  cancelLabel: intl.formatMessage({ id: 'growthKeepIt' }),
                },
                () => act?.('undoBb', { ringId: r.id }),
              )
            }
          >
            {intl.formatMessage({ id: 'growthUndo' })}
          </button>
        )}
        {showMenu && (
          <RingMenu
            label={intl.formatMessage({ id: 'growthRingActions' })}
            items={
              !isPast
                ? [
                    { label: pinLabel, onSelect: () => act?.('pin', { ringId: r.id }) },
                    { label: intl.formatMessage({ id: 'growthEditWording' }), onSelect: () => setEditor?.({ mode: 'edit', ring: r }) },
                    { label: intl.formatMessage({ id: 'growthRetireToPast' }), onSelect: () => act?.('retire', { ringId: r.id }) },
                  ]
                : [
                    { label: intl.formatMessage({ id: 'growthBringBack' }), onSelect: () => act?.('restore', { ringId: r.id }) },
                    {
                      label: intl.formatMessage({ id: 'growthDeleteForever' }),
                      onSelect: () => {
                        if (isBogey) {
                          act?.('delete', { ringId: r.id });
                          return;
                        }
                        ask(
                          {
                            title: intl.formatMessage({ id: 'growthDeleteConfirmTitle' }),
                            message: intl.formatMessage({ id: 'growthCannotUndone' }),
                            confirmLabel: intl.formatMessage({ id: 'delete' }),
                            danger: true,
                          },
                          () => act?.('delete', { ringId: r.id }),
                        );
                      },
                    },
                  ]
            }
          />
        )}
      </div>
      <div className="growth-ring-text">{r.content}</div>
      {isBogey && !isPast && <BogeyLinkLine ring={r} boons={boons} act={act} />}
      <div className="growth-ring-meta">
        {!isPast && (
          <div className="growth-strength">
            <i style={{ width: `${Math.round(meter * 100)}%` }} />
          </div>
        )}
        {r.receipts.slice(0, 3).map((p) => (
          <button
            key={p}
            className="growth-receipt"
            disabled={!onJumpToMessage}
            title={
              onJumpToMessage
                ? intl.formatMessage({ id: 'journalReceiptGo' }, { count: p + 1 })
                : intl.formatMessage({ id: 'growthReceiptEarned' }, { count: p + 1 })
            }
            onClick={() => onJumpToMessage?.(p)}
          >
            #{p + 1}
          </button>
        ))}
        {r.receipts.length > 3 && <span className="muted small">+{r.receipts.length - 3}</span>}
      </div>
      {confirm && (
        <ConfirmDialog
          title={confirm.title}
          message={confirm.message}
          confirmLabel={confirm.confirmLabel}
          cancelLabel={confirm.cancelLabel}
          danger={confirm.danger}
          onConfirm={() => confirm.then?.()}
          onClose={() => setConfirm(null)}
        />
      )}
    </div>
  );
}

export function GrowthPanel({
  focusedId,
  reloadKey,
  onJumpToMessage,
}: {
  focusedId?: string | null;
  reloadKey: number;
  /** Receipt tap-to-jump, handed to every ring card. */
  onJumpToMessage?: (index: number) => void;
}) {
  const intl = useIntl();
  const [d, setD] = useState<GrowthData | null>(null);
  const [showPast, setShowPast] = useState(false);
  const [showReview, setShowReview] = useState(false);
  const [editor, setEditor] = useState<
    | { mode: 'plant'; owner: EditorOwner }
    | { mode: 'edit'; ring: GrowthRing; owner: EditorOwner }
    | null
  >(null);
  const [resetAsk, setResetAsk] = useState(false);

  const q = focusedId ? `?participant=${encodeURIComponent(focusedId)}` : '';

  const load = useCallback(async () => {
    try {
      setD(await api.get<GrowthData>(`/api/chat/tools/growth${q}`));
    } catch {
      /* no active chat — stay hidden */
    }
  }, [q]);

  useEffect(() => {
    void load();
  }, [load, reloadKey]);

  const act = (action: string, body: Record<string, unknown> = {}) =>
    void api
      .post<GrowthData>(`/api/chat/tools/growth${q}`, { action, ...body })
      .then(setD)
      .catch(() => {});

  /** Save an open editor for the member it was opened for, not the one the
   *  sidebar follows to mid-edit. */
  const saveFor = (owner: EditorOwner, action: string, body: Record<string, unknown> = {}) =>
    void api
      .post<GrowthData>(`/api/chat/tools/growth${owner.q}`, { action, ...body })
      .then(() => load())
      .catch(() => {});

  if (!d || !d.ownerId) return null;

  const owner = editorOwner(d.ownerId, d.name);
  const openRingEditor = (v: { mode: 'edit'; ring: GrowthRing } | null) =>
    setEditor(v ? { ...v, owner } : null);

  const active = d.rings.filter((r) => !r.retired);
  const past = d.rings.filter((r) => r.retired);
  const ordinary = active.filter((r) => r.kind !== 'boon' && r.kind !== 'bogey');

  const ringCard = (r: GrowthRing, isPast: boolean) => (
    <GrowthRingRow
      key={r.id}
      ring={r}
      isPast={isPast}
      onJumpToMessage={onJumpToMessage}
      act={act}
      setEditor={openRingEditor}
      boons={d.rings.filter((b) => b.kind === 'boon' && !b.retired)}
    />
  );

  return (
    <div className="growth-panel">
      {(d.reviewPending ?? 0) > 0 && (
        <button className="growth-review-banner" onClick={() => setShowReview(true)}>
          🌱 <strong>{intl.formatMessage({ id: 'growthGrownBanner' }, { name: d.name, count: d.reviewPending })}</strong>
        </button>
      )}
      {d.kitOffer && (
        <div className="growth-review-banner kit" role="region" aria-label={intl.formatMessage({ id: 'growthKitOfferAria' })}>
          🎲 <span><strong>{intl.formatMessage({ id: 'growthKitBannerTitle' })}</strong> — {intl.formatMessage({ id: 'kitOfferWeb' }, { who: d.kitOffer.names.join(', '), count: d.kitOffer.entryCount })}</span>
          <span className="tool-row">
            <button className="ghost small" onClick={() => act('declineKit')}>{intl.formatMessage({ id: 'kitNotNow' })}</button>
            <button className="small primary" onClick={() => act('acceptKit')}>{intl.formatMessage({ id: 'kitSeedButton' })}</button>
          </span>
        </div>
      )}
      {d.hasLegacyBlob && (
        <p className="muted small">
          {intl.formatMessage({ id: 'growthLegacyNote' })}
        </p>
      )}
      {active.length === 0 && past.length === 0 && !d.hasLegacyBlob && (
        <p className="muted small">
          {intl.formatMessage({ id: 'growthHasntGrown' }, { name: d.name })}
        </p>
      )}
      {/* Boons and bogies live on the Character State line now
          (maintainer, 2026-11-23): one home, not two. */}
      {TIERS.map(([tier, label]) => {
        const rings = ordinary.filter((r) => r.tier === tier);
        if (rings.length === 0) return null;
        return (
          <div key={tier}>
            <div className={`growth-tier-head tier-${tier}`}>
              <span className="growth-tier-dot" />
              {intl.formatMessage({ id: label })}
            </div>
            {rings.map((r) => ringCard(r, false))}
          </div>
        );
      })}
      {past.length > 0 && (
        <button className="link-btn growth-past-toggle" onClick={() => setShowPast((v) => !v)}>
          {showPast ? '▾' : '▸'} {intl.formatMessage({ id: 'growthPastToggle' }, { count: past.length })}
        </button>
      )}
      {showPast && past.map((r) => ringCard(r, true))}
      <div className="tool-row growth-actions">
        <button className="small" disabled={d.passRunning} onClick={() => act('check')}>
          {d.passRunning ? intl.formatMessage({ id: 'checkingEllipsis' }) : intl.formatMessage({ id: 'growthCheckNow' })}
        </button>
        <button className="small" onClick={() => setEditor({ mode: 'plant', owner })}>{intl.formatMessage({ id: 'growthPlantRing' })}</button>
        {d.kitReplay && !d.kitOffer && (
          <button className="small" onClick={() => act('kitAgain')}>{intl.formatMessage({ id: 'growthSeedFromCard' })}</button>
        )}
        <span className="grow" />
        <button className="small danger" onClick={() => setResetAsk(true)}>
          {intl.formatMessage({ id: 'sidebarResetAction' })}
        </button>
      </div>
      {editor?.mode === 'plant' && (
        <RingEditor
          title={intl.formatMessage({ id: 'growthPlantRingFor' }, { name: editor.owner.name })}
          onClose={() => setEditor(null)}
          onSave={(text, category) => {
            saveFor(editor.owner, 'plant', { text, category });
            setEditor(null);
          }}
        />
      )}
      {editor?.mode === 'edit' && (
        <RingEditor
          title={intl.formatMessage({ id: 'growthEditRingFor' }, { name: editor.owner.name })}
          initialText={editor.ring.content}
          initialCategory={editor.ring.category}
          onClose={() => setEditor(null)}
          onSave={(text, category) => {
            saveFor(editor.owner, 'edit', { ringId: editor.ring.id, text, category });
            setEditor(null);
          }}
        />
      )}
      {resetAsk && (
        <ConfirmDialog
          title={intl.formatMessage({ id: 'growthResetConfirm' }, { name: d.name })}
          message={intl.formatMessage({ id: 'growthResetBody' })}
          confirmLabel={intl.formatMessage({ id: 'sidebarResetAction' })}
          danger
          onConfirm={() => act('reset')}
          onClose={() => setResetAsk(false)}
        />
      )}
      {showReview && (
        <GrowthReviewModal
          onClose={() => {
            setShowReview(false);
            void load();
          }}
        />
      )}
    </div>
  );
}

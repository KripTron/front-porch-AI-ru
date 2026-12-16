// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Memory half of the chat-tools sidebar: wiki pick, RAG / embedding, journal,
// growth, and the "Where we are" recap. Desktop twin is chat_tools_facade.memory.

import { useEffect, useState } from 'react';
import { api } from '../api/client';
import { useIntl } from 'react-intl';
import { ExpandableText } from './ExpandableText';
import { GrowthPanel } from './GrowthPanel';
import { JournalPanel } from './JournalPanel';
import { MemoryLinks } from './ChatToolsMemoryBank';
import { SummaryRecapField } from './SummaryRecapField';
import {
  NumField,
  Toggle,
  type ToolsApply,
  type ToolsSettings,
  type ToolsState,
  type ToolsToggle,
} from './ChatToolsShared';

function wikiHostLabel(url: string): string {
  try {
    const u = new URL(url.includes('://') ? url : `https://${url}`);
    const path = u.pathname.replace(/\/$/, '');
    if (!path) return u.host || url;
    return `${u.host}${path}`;
  } catch {
    return url;
  }
}

export function ChatToolsWiki({
  t,
  q,
  apply,
}: {
  t: ToolsState;
  q: string;
  apply: ToolsApply;
}) {
  return (
    <WikiPicker
      value={t.wikiBaseUrl ?? ''}
      saved={t.wikiSavedUrls ?? []}
      onSave={(url) => apply(api.post<ToolsState>(`/api/chat/tools/wiki${q}`, { wikiBaseUrl: url }))}
    />
  );
}

function WikiPicker({
  value,
  saved,
  onSave,
}: {
  value: string;
  saved: string[];
  onSave: (url: string) => void;
}) {
  const intl = useIntl();
  const urls = [...saved];
  if (value && !urls.includes(value)) urls.unshift(value);
  if (urls.length === 0 && !value) return null;
  return (
    <details className="tool-section" data-testid="wiki-picker" open>
      <summary>{intl.formatMessage({ id: 'wikiChip' })}</summary>
      <div className="tool-body">
        <p className="muted small">{intl.formatMessage({ id: 'wikiScopeNote' })}</p>
        <label className="tool-toggle">
          <span>{intl.formatMessage({ id: 'wikiNoneOff' })}</span>
          <input
            type="radio"
            name="wiki-pick"
            checked={!value}
            onChange={() => onSave('')}
          />
        </label>
        {urls.map((url) => (
          <label key={url} className="tool-toggle">
            <span>{wikiHostLabel(url)}</span>
            <input
              type="radio"
              name="wiki-pick"
              checked={value === url}
              onChange={() => onSave(url)}
            />
          </label>
        ))}
      </div>
    </details>
  );
}

function EmbeddingStatus({ t }: { t: ToolsState }) {
  const intl = useIntl();
  const e = t.memory.embedding;
  if (!e) {
    return (
      <p className="muted small">
        {intl.formatMessage({ id: 'memorySetupDesktopOnly' })}
      </p>
    );
  }
  if (e.available) {
    return <p className="muted small">{intl.formatMessage({ id: 'memoryEngineReadyWeb' })}</p>;
  }
  if (e.settingUp) {
    const pct =
      typeof e.setupProgress === 'number' && e.setupProgress >= 0
        ? Math.round(e.setupProgress * 100)
        : null;
    return (
      <div className="rag-engine-status">
        <p className="muted small">{e.setupStatus || intl.formatMessage({ id: 'memorySettingUp' })}</p>
        <div className="rag-progress-track" aria-hidden>
          <div
            className="rag-progress-fill"
            style={pct == null ? { width: '30%', opacity: 0.5 } : { width: `${pct}%` }}
          />
        </div>
        {pct != null && <p className="muted small">{pct}%</p>}
      </div>
    );
  }
  if (e.setupError || e.lastEngineError) {
    return (
      <p className="muted small rag-engine-error">
        {intl.formatMessage({ id: 'memorySetupFailedWeb' }, { error: e.setupError || e.lastEngineError })}
      </p>
    );
  }
  if (!e.modelOnDisk) {
    return (
      <p className="muted small">
        {intl.formatMessage({ id: 'memoryModelMissingWeb' })}
      </p>
    );
  }
  return <p className="muted small">{intl.formatMessage({ id: 'memoryEngineStarting' })}</p>;
}

function LastRagReceipt({ t }: { t: ToolsState }) {
  const intl = useIntl();
  const r = t.memory.lastRagReceipt;
  const status = r?.status ?? 'ok';
  const counts = r
    ? [
        r.budget_trimmed > 0 ? intl.formatMessage({ id: 'receiptSuffixTrimmed' }, { count: r.budget_trimmed }) : null,
        r.journal_deduped > 0 ? intl.formatMessage({ id: 'receiptSuffixDeduped' }, { count: r.journal_deduped }) : null,
      ].filter(Boolean)
    : [];
  const suffix = counts.length ? intl.formatMessage({ id: 'receiptCountsWrap' }, { parts: counts.join(', ') }) : '';
  let summary: string;
  if (!r) {
    summary = intl.formatMessage({ id: 'receiptNothingScrolled' });
  } else if (status === 'error') {
    summary = intl.formatMessage({ id: 'receiptEngineError' });
  } else if (status === 'skipped_no_cues') {
    summary = intl.formatMessage({ id: 'receiptNoCues' });
  } else if (status === 'not_operational') {
    summary = intl.formatMessage({ id: 'receiptNotOperationalWeb' });
  } else if (r.injected.length === 0) {
    summary = intl.formatMessage({ id: 'receiptSearchedNothing' }) + suffix;
  } else {
    summary = intl.formatMessage({ id: 'receiptWovenIn' }, { count: r.injected.length }) + suffix;
  }
  return (
    <div className="rag-receipt">
      <p className="muted small">{summary}</p>
      {status === 'ok' && r?.injected.map((line, i) => (
        <div key={i} className="rag-receipt-line">
          <strong>{line.other_chat ? intl.formatMessage({ id: 'receiptStampOtherChat' }) : line.day != null ? intl.formatMessage({ id: 'dayLabel' }, { day: line.day }) : ''}</strong>{' '}
          <ExpandableText text={line.preview} lines={4} className="muted small" />
        </div>
      ))}
    </div>
  );
}

export function ChatToolsMemory({
  t,
  focusedId,
  reloadKey,
  settings,
  onJumpToMessage,
}: {
  t: ToolsState;
  focusedId?: string | null;
  reloadKey: number;
  settings: ToolsSettings;
  /** Receipt tap-to-jump, handed on to the Growth timeline and the Journal
   *  cards, as the desktop sidebar does. */
  onJumpToMessage?: (index: number) => void;
}) {
  const intl = useIntl();
  const memoryLocked = t.memory.ragScope === 'group' && t.memory.ragGlobalEnabled === false;
  const memoryRuns = t.memory.ragEnabled && !memoryLocked;
  return (
    <>
      <details className="tool-section">
        <summary>{intl.formatMessage({ id: 'memoryTitle' })}</summary>
        <div className="tool-body">
          <Toggle
            label={intl.formatMessage({ id: 'useMemoryRag' })}
            value={t.memory.ragEnabled}
            disabled={memoryLocked}
            onChange={(v) => settings({ ragEnabled: v })}
          />
          {memoryLocked && <p className="muted small">{intl.formatMessage({ id: 'memoryOffEverywhere' })}</p>}
          {memoryRuns && (
            <>
              <EmbeddingStatus t={t} />
              <LastRagReceipt t={t} />
              <MemoryLinks
                focusedId={focusedId}
                settings={
                  <>
                    <NumField
                      label={intl.formatMessage({ id: 'ragPastMoments' })}
                      value={t.memory.ragRetrievalCount}
                      onCommit={(v) => settings({ ragRetrievalCount: v })}
                    />
                    <p className="muted small">{intl.formatMessage({ id: 'ragWeaveHintWeb' })}</p>
                    <NumField
                      label={intl.formatMessage({ id: 'ragMessagesPerMoment' })}
                      value={t.memory.ragWindowSize}
                      onCommit={(v) => settings({ ragWindowSize: v })}
                    />
                    <p className="muted small">{intl.formatMessage({ id: 'ragSceneKeepHintWeb' })}</p>
                  </>
                }
              />
            </>
          )}
          <Toggle label={intl.formatMessage({ id: 'journalToggleLabel' })} value={t.memory.journalEnabled} onChange={(v) => settings({ journalEnabled: v })} />
          {t.memory.journalEnabled ? (
            <>
              <NumField label={intl.formatMessage({ id: 'journalIntervalLabel' })} value={t.memory.journalInterval} onCommit={(v) => settings({ journalInterval: v })} />
              <Toggle
                label={intl.formatMessage({ id: 'journalReviewFirst' })}
                value={t.memory.journalReviewFirst ?? false}
                onChange={(v) => settings({ journalReviewFirst: v })}
              />
              <JournalPanel
            focusedId={focusedId}
            reloadKey={reloadKey}
            onJumpToMessage={onJumpToMessage}
          />
            </>
          ) : (
            <p className="muted small">
              {intl.formatMessage({ id: 'recapJournalOffMemoryWeb' })}
            </p>
          )}
          <Toggle
            label={intl.formatMessage({ id: 'recapMafiaImport' })}
            value={t.memory.importLlmertaPorchMemories ?? true}
            onChange={(v) => settings({ importLlmertaPorchMemories: v })}
          />
          <p className="muted small">
            {intl.formatMessage({ id: 'recapMafiaNoteWeb' })}
          </p>
        </div>
      </details>

      <details className="tool-section">
        <summary>{intl.formatMessage({ id: 'growthSummary' })}</summary>
        <div className="tool-body">
          <Toggle label={intl.formatMessage({ id: 'growthCharacterGrowth' })} value={t.memory.growthEnabled} onChange={(v) => settings({ growthEnabled: v })} />
          {!t.memory.growthEnabled && (
            <p className="muted small">
              {intl.formatMessage({ id: 'growthRingsNote' })}
            </p>
          )}
          {t.memory.growthEnabled && (
            <>
              <NumField label={intl.formatMessage({ id: 'growthCheckEveryMsgs' })} value={t.memory.growthInterval} onCommit={(v) => settings({ growthInterval: v })} />
              <Toggle
                label={intl.formatMessage({ id: 'growthReviewFirst' })}
                value={t.memory.growthReviewFirst}
                onChange={(v) => settings({ growthReviewFirst: v })}
              />
              <GrowthPanel
            focusedId={focusedId}
            reloadKey={reloadKey}
            onJumpToMessage={onJumpToMessage}
          />
            </>
          )}
        </div>
      </details>
    </>
  );
}

export function ChatToolsRecap({
  t,
  q,
  apply,
  toggle,
  reloadKey,
}: {
  t: ToolsState;
  q: string;
  apply: ToolsApply;
  toggle: ToolsToggle;
  reloadKey: number;
}) {
  const intl = useIntl();
  const [editingRecap, setEditingRecap] = useState(false);
  useEffect(() => {
    setEditingRecap(false);
  }, [reloadKey]);

  const journalOn = t.memory.journalEnabled;

  return (
      <details className="tool-section">
        <summary>{intl.formatMessage({ id: 'recapWhereWeAre' })}</summary>
        <div className="tool-body">
          {!journalOn ? (
            <p className="muted small">
              {intl.formatMessage({ id: 'recapJournalOffWeb' })}
            </p>
          ) : (
            <>
              <SummaryRecapField
                value={t.summary.text}
                editing={editingRecap}
                onCommit={(text) => apply(api.post<ToolsState>(`/api/chat/tools/summary${q}`, { text }))}
                onStartEditing={() => setEditingRecap(true)}
                onStopEditing={() => setEditingRecap(false)}
              />
              <div className="tool-row">
                {t.summary.text.trim() !== '' && (
                  <button
                    type="button"
                    onClick={() => setEditingRecap((v) => !v)}
                  >
                    {editingRecap ? intl.formatMessage({ id: 'recapDone' }) : intl.formatMessage({ id: 'edit' })}
                  </button>
                )}
                <button
                  className="primary"
                  disabled={t.summary.isGenerating}
                  onClick={() => apply(api.post<ToolsState>(`/api/chat/tools/summary${q}`, { action: 'regenerate' }))}
                >
                  {t.summary.isGenerating ? intl.formatMessage({ id: 'recapGenerating' }) : intl.formatMessage({ id: 'regenerate' })}
                </button>
              </div>
              <Toggle label={intl.formatMessage({ id: 'recapPauseUpdates' })} value={t.summary.paused} onChange={(v) => toggle('summaryPaused', v)} />
            </>
          )}
        </div>
      </details>
  );
}

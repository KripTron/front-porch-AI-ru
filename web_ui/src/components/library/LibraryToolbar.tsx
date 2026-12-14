// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Library toolbar (search / sort / scope / grid size / create / import / select)
// and the bulk-selection bar. Presentational — every action is a callback.

import type { MouseEvent } from 'react';
import { useIntl } from 'react-intl';
import type { SearchScope } from '../../hooks/useLibrary';
import { HomeModeToggle } from '../HomeModeToggle';

export function LibraryToolbar({
  search,
  setSearch,
  sort,
  setSort,
  scope,
  setScope,
  searching,
  gridMin,
  setGridMin,
  importing,
  inFolder,
  onRefresh,
  onNewFolder,
  onImportMenu,
  onStartSelect,
  onStartOrganize,
}: {
  search: string;
  setSearch: (v: string) => void;
  sort: string;
  setSort: (v: string) => void;
  scope: SearchScope;
  setScope: (v: SearchScope) => void;
  searching: boolean;
  gridMin: number;
  setGridMin: (v: number) => void;
  importing: boolean;
  /** Inside a folder the button makes a subfolder. */
  inFolder: boolean;
  onRefresh: () => void;
  onNewFolder: () => void;
  onImportMenu: (e: MouseEvent) => void;
  onStartSelect: () => void;
  onStartOrganize: () => void;
}) {
  const intl = useIntl();
  const message = (id: string, values?: Record<string, string | number | boolean>) => intl.formatMessage({ id }, values);
  return (
    <div className="search-row">
      <HomeModeToggle mode="chats" />
      <input
        className="search"
        placeholder={message('searchCharacters')}
        value={search}
        onChange={(e) => setSearch(e.target.value)}
      />
      <select
        className="sort-select"
        value={sort}
        onChange={(e) => setSort(e.target.value)}
        aria-label={message('sortCharacters')}
      >
        <option value="name">{message('sortName')}</option>
        <option value="recent">{message('sortRecent')}</option>
        <option value="messages">{message('sortMostMessages')}</option>
        <option value="importDate">{message('sortImportDate')}</option>
      </select>
      {searching && (
        <select
          className="sort-select"
          value={scope}
          onChange={(e) => setScope(e.target.value as SearchScope)}
          aria-label={message('searchScope')}
          title={message('whereToSearch')}
        >
          <option value="currentFolder">{message('scopeThisFolder')}</option>
          <option value="folderRecursive">{message('scopeSubfolders')}</option>
          <option value="allCharacters">{message('scopeEverywhere')}</option>
        </select>
      )}
      <label className="grid-size" title={message('cardSize')}>
        <span aria-hidden>🔍</span>
        <input
          type="range"
          min={110}
          max={320}
          step={10}
          value={gridMin}
          onChange={(e) => setGridMin(Number(e.target.value))}
          aria-label={message('cardSize')}
        />
      </label>
      <button
        className="ghost import-btn"
        onClick={onRefresh}
        title={message('refreshTooltip')}
      >
        ⟳
      </button>
      <button
        className="ghost import-btn"
        onClick={onStartSelect}
        title={message('multiSelectTooltip')}
      >
        ☑
      </button>
      <button className="ghost import-btn" onClick={onStartOrganize} title={message('organizeTooltip')}>
        📂
      </button>
      <button
        className="ghost import-btn"
        onClick={onNewFolder}
        title={message(inFolder ? 'newSubfolderCaps' : 'newFolderCaps')}
      >
        📁＋
      </button>
      <button
        className="ghost import-btn"
        disabled={importing}
        onClick={onImportMenu}
        title={message('importTooltip')}
      >
        {importing ? message('importBusy') : message('importButton')}
      </button>
    </div>
  );
}

export function SelectionBar({
  count,
  organizing = false,
  onSelectAll,
  onSelectNone,
  onMove,
  onExport,
  exporting = false,
  onDelete,
  onCancel,
}: {
  count: number;
  organizing?: boolean;
  onSelectAll: () => void;
  onSelectNone: () => void;
  onMove: () => void;
  /** Save the selection as a .porch (one) or .porchpack (two or more). */
  onExport?: () => void;
  exporting?: boolean;
  onDelete: () => void;
  onCancel: () => void;
}) {
  const intl = useIntl();
  const message = (id: string, values?: Record<string, string | number | boolean>) => intl.formatMessage({ id }, values);
  return (
    <div className="selection-bar">
      <button className="icon-btn" title={message('cancelSelection')} aria-label={message('cancelSelection')} onClick={onCancel}>
        ✕
      </button>
      <span className="sel-count" data-organizing={organizing || undefined}>
        {message('selectedCount', { count })}
      </span>
      <button className="link-btn" onClick={onSelectAll}>
        {message('selectAll')}
      </button>
      <button className="link-btn" disabled={count === 0} onClick={onSelectNone}>
        {message('selectNone')}
      </button>
      <div className="sel-actions">
        <button className="ghost small" disabled={count === 0} onClick={onMove}>
          {message('moveButton')}
        </button>
        {onExport && (
          <button className="ghost small" disabled={count === 0 || exporting} onClick={onExport}>
            {exporting ? message('exportBusy') : message('exportButton')}
          </button>
        )}
        <button className="danger-btn small" disabled={count === 0} onClick={onDelete}>
          {message('deleteButton')}
        </button>
      </div>
    </div>
  );
}

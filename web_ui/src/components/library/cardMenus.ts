// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Library kebab/right-click menus. Extracted from CharactersPage so that page
// stays under the file-size cap while Manage Chats lands after Start new chat.

import type { CardMenuItem } from './CardMenu';
import type { LibChar, LibFolder, LibGroup } from '../../hooks/useLibrary';

export function characterCardMenu(
  _c: LibChar,
  a: {
    inFolder: boolean;
    onNewChat: () => void;
    onHistory: () => void;
    onEdit: () => void;
    onEnhance: () => void;
    onAvatarGallery: () => void;
    onDuplicate: () => void;
    /** "Use as persona" — omitted when the host can't convert. */
    onUseAsPersona?: () => void;
    onExportPng: () => void;
    onExportJson: () => void;
    onMove: () => void;
    onRemoveFolder: () => void;
    onDelete: () => void;
  },
): CardMenuItem[] {
  return [
    { labelKey: 'menuStartNewChat', icon: '💬', onClick: a.onNewChat },
    { labelKey: 'menuManageChats', icon: '📂', onClick: a.onHistory },
    { labelKey: 'menuEditCharacter', icon: '✏️', onClick: a.onEdit },
    { labelKey: 'menuAiEnhance', icon: '✨', onClick: a.onEnhance },
    { labelKey: 'menuAvatarGallery', icon: '🖼', onClick: a.onAvatarGallery },
    { labelKey: 'menuDuplicateCharacter', icon: '⧉', onClick: a.onDuplicate },
    ...(a.onUseAsPersona
      ? [{ labelKey: 'menuUseAsPersona', icon: '🎭', onClick: a.onUseAsPersona }]
      : []),
    { labelKey: 'menuExportPng', icon: '🖼', onClick: a.onExportPng },
    { labelKey: 'menuExportJson', icon: '📄', onClick: a.onExportJson },
    { labelKey: 'menuMoveFolderEllipsis', icon: '📁', onClick: a.onMove },
    ...(a.inFolder
      ? [{ labelKey: 'menuRemoveFromFolder', icon: '📤', onClick: a.onRemoveFolder }]
      : []),
    { labelKey: 'delete', icon: '🗑', danger: true, onClick: a.onDelete },
  ];
}

export function groupCardMenu(
  _g: LibGroup,
  a: {
    inFolder: boolean;
    onNewChat: () => void;
    onHistory: () => void;
    onEdit: () => void;
    onDuplicate: () => void;
    onExportPng: () => void;
    onExtract: () => void;
    onMove: () => void;
    onRemoveFolder: () => void;
    onDelete: () => void;
  },
): CardMenuItem[] {
  return [
    { labelKey: 'menuStartNewChat', icon: '💬', onClick: a.onNewChat },
    { labelKey: 'menuManageChats', icon: '📂', onClick: a.onHistory },
    { labelKey: 'menuEditGroup', icon: '✏️', onClick: a.onEdit },
    { labelKey: 'menuDuplicateGroup', icon: '⧉', onClick: a.onDuplicate },
    { labelKey: 'menuExportPng', icon: '🖼', onClick: a.onExportPng },
    { labelKey: 'menuExtract', icon: '👥', onClick: a.onExtract },
    { labelKey: 'menuMoveFolder', icon: '📁', onClick: a.onMove },
    ...(a.inFolder
      ? [{ labelKey: 'menuRemoveFromFolder', icon: '📤', onClick: a.onRemoveFolder }]
      : []),
    { labelKey: 'delete', icon: '🗑', danger: true, onClick: a.onDelete },
  ];
}

export function folderCardMenu(
  _f: LibFolder,
  a: {
    onRename: () => void;
    onNewSubfolder: () => void;
    /** "Delete Folder…" opens the one dialog that offers both deletions. */
    onDelete: () => void;
  },
): CardMenuItem[] {
  return [
    { labelKey: 'menuRenameFolder', icon: '✏️', onClick: a.onRename },
    { labelKey: 'newSubfolderCaps', icon: '📂', onClick: a.onNewSubfolder },
    { labelKey: 'menuDeleteFolderEllipsis', icon: '🗑', danger: true, onClick: a.onDelete },
  ];
}

export function importCardMenu(a: {
  onImportCards: () => void;
  onImportFolder: () => void;
  onImportByaf: () => void;
  /** Front Porch's own .porch / .porchpack files (issue #348). */
  onImportPorch?: () => void;
}): CardMenuItem[] {
  return [
    { labelKey: 'importMenuCards', icon: '🖼', onClick: a.onImportCards },
    { labelKey: 'importMenuFolder', icon: '📁', onClick: a.onImportFolder },
    {
      labelKey: 'importMenuByaf',
      icon: '📦',
      onClick: a.onImportByaf,
    },
    ...(a.onImportPorch
      ? [{ labelKey: 'importMenuPorch', icon: '🗂', onClick: a.onImportPorch }]
      : []),
  ];
}

// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// .porch / .porchpack (issue #348): export the selected characters (one
// .porch, or one .porchpack for two or more) and import those files. The
// Dart relay runs the same exporter and importer as the desktop library.
// What went well is a notice; only what failed is an error.

import { useCallback, useState } from 'react';
import { api } from '../api/client';
import { downloadBlob } from '../pages/story/storyUtil';
import { translate } from '../i18n/language';

/** What the relay reports for one imported file. */
export type PorchImportReport = {
  imported: string[];
  skipped: string[];
  refused: string[];
  chats: number;
  message: string;
};

function names(list: string[]): string {
  const shown = 8;
  if (list.length <= shown) return list.join(', ');
  return `${list.slice(0, shown).join(', ')}${translate('porchAndMore', { count: list.length - shown })}`;
}

/** The desktop's words after an export: the file, and any groups left out. */
export function exportNotice(count: number, fileName: string, groupsLeftOut: number): string {
  return translate('exportNotice', { count, file: fileName, hasGroups: groupsLeftOut > 0 });
}

/** One summary across every file, in the desktop's words: what was imported
 *  or skipped is a notice; what was refused or failed is the error. */
export function porchOutcome(
  reports: PorchImportReport[],
  failures: string[],
): { notice: string; error: string } {
  const imported = reports.flatMap((r) => r.imported);
  const skipped = reports.flatMap((r) => r.skipped);
  const chats = reports.reduce((n, r) => n + r.chats, 0);
  const notice = [
    ...(imported.length > 0
      ? [translate('importNotice', { count: imported.length, chats, hasChats: chats > 0 })]
      : []),
    ...(skipped.length > 0 ? [translate('skippedNotice', { count: skipped.length, names: names(skipped) })] : []),
  ].join('\n');
  const error = [...reports.flatMap((r) => r.refused), ...failures].join('\n');
  if (!notice && !error) return { notice: translate('noCharsInFiles'), error: '' };
  return { notice, error };
}

export function usePorchTransfer(opts: {
  reload: () => void;
  setError: (msg: string) => void;
  cancelSelecting: () => void;
}) {
  const { reload, setError, cancelSelecting } = opts;
  const [busy, setBusy] = useState(false);
  const [notice, setNotice] = useState('');

  const exportPorch = useCallback(
    async (ids: string[]) => {
      if (ids.length === 0) return;
      setBusy(true);
      setError('');
      setNotice('');
      try {
        const file = await api.postForFile('/api/porch/export', { ids }, 'characters.porch');
        downloadBlob(file.blob, file.fileName);
        cancelSelecting();
        setNotice(
          exportNotice(
            Number(file.headers.get('X-Porch-Count') ?? ids.length),
            file.fileName,
            Number(file.headers.get('X-Porch-Groups-Left-Out') ?? 0),
          ),
        );
      } catch (e) {
        setError(e instanceof Error ? e.message : translate('exportIncomplete'));
      } finally {
        setBusy(false);
      }
    },
    [cancelSelecting, setError],
  );

  const importPorch = useCallback(
    async (files: FileList | null) => {
      if (!files || files.length === 0) return;
      setBusy(true);
      setError('');
      setNotice('');
      const reports: PorchImportReport[] = [];
      const failures: string[] = [];
      for (const file of Array.from(files)) {
        try {
          reports.push(await api.upload<PorchImportReport>('/api/porch/import', file));
        } catch (e) {
          failures.push(
            e instanceof Error ? e.message : translate('porchImportFailed', { name: file.name }),
          );
        }
      }
      setBusy(false);
      if (reports.some((r) => r.imported.length > 0)) reload();
      const outcome = porchOutcome(reports, failures);
      setNotice(outcome.notice);
      setError(outcome.error);
    },
    [reload, setError],
  );

  return { busy, notice, exportPorch, importPorch };
}

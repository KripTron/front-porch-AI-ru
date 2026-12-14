// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// This file is part of Front Porch AI.
//
// Front Porch AI is free software: you can redistribute it and/or modify
// it under the terms of the GNU Affero General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.
//
// Front Porch AI is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
// GNU Affero General Public License for more details.
//
// You should have received a copy of the GNU Affero General Public License
// along with Front Porch AI. If not, see <https://www.gnu.org/licenses/>.

import 'dart:io';

import 'package:flutter/material.dart';

import 'package:front_porch_ai/ui/theme/app_colors.dart';
import 'package:front_porch_ai/l10n/strings.dart';

Future<({bool importChats, bool applySettings})?> showHomeBulkByafConfirm(
  BuildContext context,
  List<String> paths,
) async {
  final l10n = stringsOf(context);
  bool importChats = true;
  bool applySettings = true;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogCtx) => StatefulBuilder(
      builder: (ctx, setLocal) => AlertDialog(
        backgroundColor: AppColors.surfaceOf(ctx),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: AppColors.porchHoneyOf(ctx).withValues(alpha: 0.5),
          ),
        ),
        title: Row(
          children: [
            Icon(Icons.library_add, color: AppColors.porchHoneyOf(ctx)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                l10n.importByafChars(paths.length),
                style: TextStyle(color: AppColors.textPrimary(ctx)),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.byafBatchNote,
              style: TextStyle(
                color: AppColors.textSecondary(ctx),
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 8),
            CheckboxListTile(
              value: importChats,
              onChanged: (v) => setLocal(() => importChats = v ?? true),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(
                l10n.alsoImportHistory,
                style: TextStyle(color: AppColors.textPrimary(ctx)),
              ),
            ),
            CheckboxListTile(
              value: applySettings,
              onChanged: (v) => setLocal(() => applySettings = v ?? true),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(
                l10n.applyByafSettings,
                style: TextStyle(color: AppColors.textPrimary(ctx)),
              ),
              subtitle: Text(
                l10n.byafSettingsSubtitle,
                style: TextStyle(
                  color: AppColors.textSecondary(ctx),
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              l10n.cancel,
              style: TextStyle(color: AppColors.textTertiary(ctx)),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.importCount(paths.length)),
          ),
        ],
      ),
    ),
  );

  if (confirmed != true) return null;
  return (importChats: importChats, applySettings: applySettings);
}

Future<(bool, bool, bool, bool)?> showHomeFolderImportDialog(
  BuildContext context,
  List<File> pngFiles,
  List<File> byafFiles,
) {
  final l10n = stringsOf(context);
  bool importPng = pngFiles.isNotEmpty;
  bool importByaf = byafFiles.isNotEmpty;
  bool importChats = true;
  bool applySettings = true;
  final accent = AppColors.porchHoneyOf(context);
  return showDialog<(bool, bool, bool, bool)>(
    context: context,
    builder: (dialogCtx) => StatefulBuilder(
      builder: (ctx, setLocal) {
        final count =
            (importPng ? pngFiles.length : 0) +
            (importByaf ? byafFiles.length : 0);
        return AlertDialog(
          backgroundColor: AppColors.surfaceOf(ctx),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(color: accent.withValues(alpha: 0.5)),
          ),
          title: Row(
            children: [
              Icon(Icons.library_add, color: accent),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  l10n.importFromFolder,
                  style: TextStyle(color: AppColors.textPrimary(ctx)),
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.folderContains,
                style: TextStyle(
                  color: AppColors.textSecondary(ctx),
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 4),
              if (pngFiles.isNotEmpty)
                CheckboxListTile(
                  value: importPng,
                  onChanged: (v) => setLocal(() => importPng = v ?? false),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    l10n.folderImportPngCount(pngFiles.length),
                    style: TextStyle(color: AppColors.textPrimary(ctx)),
                  ),
                ),
              if (byafFiles.isNotEmpty)
                CheckboxListTile(
                  value: importByaf,
                  onChanged: (v) => setLocal(() => importByaf = v ?? false),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    l10n.folderImportByafCount(byafFiles.length),
                    style: TextStyle(color: AppColors.textPrimary(ctx)),
                  ),
                ),
              if (byafFiles.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 24),
                  child: CheckboxListTile(
                    value: importChats && importByaf,
                    onChanged: importByaf
                        ? (v) => setLocal(() => importChats = v ?? true)
                        : null,
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(
                      l10n.alsoImportHistoryTheirs,
                      style: TextStyle(
                        color: importByaf
                            ? AppColors.textSecondary(ctx)
                            : AppColors.textTertiary(ctx),
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              if (byafFiles.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 24),
                  child: CheckboxListTile(
                    value: applySettings && importByaf,
                    onChanged: importByaf
                        ? (v) => setLocal(() => applySettings = v ?? true)
                        : null,
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(
                      l10n.applySettingsTheirs,
                      style: TextStyle(
                        color: importByaf
                            ? AppColors.textSecondary(ctx)
                            : AppColors.textTertiary(ctx),
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                l10n.cancel,
                style: TextStyle(color: AppColors.textTertiary(ctx)),
              ),
            ),
            ElevatedButton(
              onPressed: count == 0
                  ? null
                  : () => Navigator.pop(ctx, (
                      importPng,
                      importByaf,
                      importChats,
                      applySettings,
                    )),
              child: Text(l10n.importCount(count)),
            ),
          ],
        );
      },
    ),
  );
}

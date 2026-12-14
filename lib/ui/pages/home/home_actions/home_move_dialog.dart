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

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/ui/pages/home/library_selection.dart';
import 'package:front_porch_ai/ui/theme/app_colors.dart';
import 'package:front_porch_ai/ui/widgets/widgets.dart';
import 'package:front_porch_ai/l10n/strings.dart';

void showHomeMoveToFolderDialog(
  BuildContext context,
  FolderService folderService, {
  required String title,
  required Future<void> Function(String? folderId) onMove,
}) {
  final l10n = stringsOf(context);
  final folders = folderService.folders.toList()
    ..sort((a, b) {
      final pathA = folderService.getFolderPath(a.id).toLowerCase();
      final pathB = folderService.getFolderPath(b.id).toLowerCase();
      return pathA.compareTo(pathB);
    });

  showWarmDialog(
    context,
    title: title,
    icon: Icons.drive_file_move,
    accent: AppColors.porchHoneyOf(context),
    content: SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: Icon(
              Icons.home_outlined,
              color: AppColors.porchHoneyOf(context),
            ),
            title: Text(
              l10n.moveDialogHome,
              style: TextStyle(color: AppColors.textPrimary(context)),
            ),
            subtitle: Text(
              l10n.moveRootSubtitle,
              style: TextStyle(
                color: AppColors.textTertiary(context),
                fontSize: 12,
              ),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            onTap: () async {
              Navigator.pop(context);
              await onMove(null);
            },
          ),
          Divider(color: AppColors.borderOf(context).withValues(alpha: 0.5)),
          if (folders.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                l10n.noFoldersCreateBelow,
                style: TextStyle(color: AppColors.textTertiary(context)),
              ),
            ),
          ...folders.map((folder) {
            final folderPath = folderService.getFolderPath(folder.id);
            final isSubfolder = folder.parentId != null;
            final memberCount =
                folder.characterPaths.length + folder.groupIds.length;
            return ListTile(
              leading: Icon(
                isSubfolder ? Icons.subdirectory_arrow_right : Icons.folder,
                color: AppColors.porchAmberOf(context),
              ),
              title: Text(
                folderPath,
                style: TextStyle(color: AppColors.textPrimary(context)),
              ),
              subtitle: Text(
                l10n.folderItemCount(memberCount),
                style: TextStyle(
                  color: AppColors.textTertiary(context),
                  fontSize: 12,
                ),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              onTap: () async {
                Navigator.pop(context);
                await onMove(folder.id);
              },
            );
          }),
          Divider(color: AppColors.borderOf(context).withValues(alpha: 0.5)),
          ListTile(
            leading: Icon(
              Icons.create_new_folder,
              color: AppColors.porchHoneyOf(context),
            ),
            title: Text(
              l10n.newFolderCaps,
              style: TextStyle(color: AppColors.porchHoneyOf(context)),
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            onTap: () async {
              Navigator.pop(context);
              final name = await _promptFolderName(context);
              if (name != null && name.isNotEmpty && context.mounted) {
                final folder = await folderService.createFolder(name);
                await onMove(folder.id);
              }
            },
          ),
        ],
      ),
    ),
    actions: [warmDialogCancel(context)],
  );
}

Future<String?> _promptFolderName(BuildContext context) async {
  final l10n = stringsOf(context);
  final controller = TextEditingController();
  return showWarmDialog<String>(
    context,
    title: l10n.newFolderCaps,
    icon: Icons.create_new_folder,
    accent: AppColors.porchAmberOf(context),
    content: TextField(
      controller: controller,
      autofocus: true,
      style: TextStyle(color: AppColors.textPrimary(context)),
      decoration: InputDecoration(hintText: l10n.folderNameHintPlain),
      onSubmitted: (val) => Navigator.pop(context, val),
    ),
    actions: [
      warmDialogCancel(context),
      warmDialogConfirm(
        context,
        label: l10n.create,
        onPressed: () => Navigator.pop(context, controller.text),
      ),
    ],
  );
}

Future<void> moveHomeSelectionToFolder(
  BuildContext context,
  String? folderId,
  CharacterRepository repo,
  FolderService folderService,
  LibrarySelection selection,
) async {
  final moved = await selection.moveTo(
    folderId,
    folders: folderService,
    library: repo.characters,
  );
  if (context.mounted) snackHomeMoved(context, moved, folderId);
}

void snackHomeMoved(BuildContext context, int moved, String? folderId) {
  final l10n = stringsOf(context);
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        folderId == null
            ? l10n.movedOutOfFolder(moved)
            : l10n.movedToFolder(moved),
      ),
    ),
  );
}

void showHomeMoveSelectionDialog(
  BuildContext context, {
  required SelectionTally picks,
  required LibrarySelection selection,
}) {
  final l10n = stringsOf(context);
  final repo = Provider.of<CharacterRepository>(context, listen: false);
  final folderService = Provider.of<FolderService>(context, listen: false);
  final chars = picks.characters;
  final groups = picks.groups;
  final kind = groups == 0
      ? 'characters'
      : chars == 0
      ? 'groups'
      : 'items';
  final count = groups == 0
      ? chars
      : chars == 0
      ? groups
      : chars + groups;
  final hidden = picks.hidden;
  final title = l10n.moveSelectionTitle(
    count,
    hidden > 0 ? 'true' : 'false',
    hidden,
    kind,
  );
  showHomeMoveToFolderDialog(
    context,
    folderService,
    title: title,
    onMove: (folderId) => moveHomeSelectionToFolder(
      context,
      folderId,
      repo,
      folderService,
      selection,
    ),
  );
}

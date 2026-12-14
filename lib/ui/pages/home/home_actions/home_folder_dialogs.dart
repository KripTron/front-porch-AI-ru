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
import 'package:path/path.dart' as path;
import 'package:provider/provider.dart';

import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/ui/pages/home/home_actions/home_delete_actions.dart';
import 'package:front_porch_ai/ui/theme/app_colors.dart';
import 'package:front_porch_ai/ui/widgets/widgets.dart';
import 'package:front_porch_ai/l10n/strings.dart';

void showHomeCreateFolderDialog(
  BuildContext context,
  FolderService folderService, {
  String? parentId,
}) {
  final l10n = stringsOf(context);
  final controller = TextEditingController();
  showWarmDialog(
    context,
    title: parentId != null ? l10n.newSubfolderCaps : l10n.newFolderCaps,
    icon: Icons.create_new_folder,
    accent: AppColors.porchAmberOf(context),
    content: TextField(
      controller: controller,
      autofocus: true,
      style: TextStyle(color: AppColors.textPrimary(context)),
      decoration: InputDecoration(
        hintText: l10n.folderNameHint,
        hintStyle: TextStyle(color: AppColors.textTertiary(context)),
      ),
      onSubmitted: (value) {
        if (value.trim().isNotEmpty) {
          folderService.createFolder(value.trim(), parentId: parentId);
          Navigator.pop(context);
        }
      },
    ),
    actions: [
      warmDialogCancel(context),
      warmDialogConfirm(
        context,
        label: l10n.create,
        onPressed: () {
          if (controller.text.trim().isNotEmpty) {
            folderService.createFolder(
              controller.text.trim(),
              parentId: parentId,
            );
            Navigator.pop(context);
          }
        },
      ),
    ],
  );
}

void showHomeRenameFolderDialog(
  BuildContext context,
  CharacterFolder folder,
  FolderService folderService,
) {
  final l10n = stringsOf(context);
  final controller = TextEditingController(text: folder.name);
  showWarmDialog(
    context,
    title: l10n.menuRenameFolder,
    icon: Icons.drive_file_rename_outline,
    accent: AppColors.porchAmberOf(context),
    content: TextField(
      controller: controller,
      autofocus: true,
      style: TextStyle(color: AppColors.textPrimary(context)),
      onSubmitted: (value) {
        if (value.trim().isNotEmpty) {
          folderService.renameFolder(folder.id, value.trim());
          Navigator.pop(context);
        }
      },
    ),
    actions: [
      warmDialogCancel(context),
      warmDialogConfirm(
        context,
        label: l10n.rename,
        onPressed: () {
          if (controller.text.trim().isNotEmpty) {
            folderService.renameFolder(folder.id, controller.text.trim());
            Navigator.pop(context);
          }
        },
      ),
    ],
  );
}

void showHomeDeleteFolderDialog(
  BuildContext context,
  CharacterFolder folder,
  FolderService folderService, {
  required void Function(CharacterFolder folder) onLeaveFolder,
}) {
  final l10n = stringsOf(context);
  final charCount = folderService
      .getCharactersInFolderRecursive(folder.id)
      .length;
  final groupCount = folderService.groupIdsInFolderRecursive(folder.id).length;
  showWarmDialog(
    context,
    title: l10n.deleteFolderChoiceTitle,
    destructive: true,
    content: WarmDialogText(
      l10n.folderDeleteChoice(
        charCount,
        groupCount,
        groupCount > 0 ? 'true' : 'false',
        folder.name,
      ),
    ),
    actions: [
      warmDialogCancel(context),
      warmDialogConfirm(
        context,
        label: l10n.deleteFolderOnly,
        onPressed: () {
          folderService.deleteFolder(folder.id);
          Navigator.pop(context);
          onLeaveFolder(folder);
        },
      ),
      if (charCount > 0)
        warmDialogConfirm(
          context,
          label: l10n.deleteFolderPlusChars,
          destructive: true,
          onPressed: () {
            Navigator.pop(context);
            _deleteFolderWithCharacters(
              context,
              folder,
              folderService,
              onLeaveFolder: onLeaveFolder,
            );
          },
        ),
    ],
  );
}

Future<void> _deleteFolderWithCharacters(
  BuildContext context,
  CharacterFolder folder,
  FolderService folderService, {
  required void Function(CharacterFolder folder) onLeaveFolder,
}) async {
  final l10n = stringsOf(context);
  final repo = Provider.of<CharacterRepository>(context, listen: false);
  final filenames = folderService
      .getCharactersInFolderRecursive(folder.id)
      .toSet();
  final cards = repo.characters
      .where(
        (c) =>
            c.imagePath != null &&
            filenames.contains(path.basename(c.imagePath!)),
      )
      .toList();
  final subfolders = folderService.getSubfolders(folder.id).length;

  await runHomeMassDelete(
    context,
    cards,
    title: l10n.desktopDeleteDeepTitle(cards.length, folder.name),
    message: l10n.desktopDeleteFolderDeepMessage(
      cards.length,
      subfolders > 0 ? 'true' : 'false',
      folder.name,
    ),
    afterDelete: () async {
      await folderService.deleteFolder(folder.id);
      onLeaveFolder(folder);
    },
  );
}

void runHomeFolderDialogAction(
  BuildContext context,
  FolderDialogAction action, {
  CharacterFolder? folder,
  String? parentId,
  required void Function(CharacterFolder folder) onLeaveFolder,
}) {
  final folderService = Provider.of<FolderService>(context, listen: false);
  switch (action) {
    case FolderDialogAction.create:
      showHomeCreateFolderDialog(context, folderService, parentId: parentId);
      break;
    case FolderDialogAction.rename:
      if (folder != null) {
        showHomeRenameFolderDialog(context, folder, folderService);
      }
      break;
    case FolderDialogAction.delete:
      if (folder != null) {
        showHomeDeleteFolderDialog(
          context,
          folder,
          folderService,
          onLeaveFolder: onLeaveFolder,
        );
      }
      break;
  }
}

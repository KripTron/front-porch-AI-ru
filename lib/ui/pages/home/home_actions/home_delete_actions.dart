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

import 'package:front_porch_ai/models/models.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/ui/dialogs/dialogs.dart';
import 'package:front_porch_ai/ui/theme/app_colors.dart';
import 'package:front_porch_ai/ui/widgets/widgets.dart';
import 'package:front_porch_ai/l10n/strings.dart';

void confirmDeleteHomeCharacter(BuildContext context, CharacterCard character) {
  final l10n = stringsOf(context);
  showWarmDialog(
    context,
    title: l10n.deleteCharTitleCaps,
    icon: Icons.warning_amber_rounded,
    destructive: true,
    content: WarmDialogText(l10n.deleteCharBody(character.name)),
    actions: [
      warmDialogCancel(context),
      warmDialogConfirm(
        context,
        label: l10n.delete,
        destructive: true,
        onPressed: () async {
          Navigator.of(context).pop();
          final repo = Provider.of<CharacterRepository>(context, listen: false);
          final worldRepo = Provider.of<WorldRepository>(
            context,
            listen: false,
          );
          final storageService = Provider.of<StorageService>(
            context,
            listen: false,
          );
          await repo.deleteCharacter(
            character,
            worldRepo: worldRepo,
            chatsDir: storageService.chatsDir,
          );
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(l10n.characterDeleted(character.name))),
            );
          }
        },
      ),
    ],
  );
}

void confirmDeleteHomeGroup(BuildContext context, GroupChat group) {
  final l10n = stringsOf(context);
  showWarmDialog(
    context,
    title: l10n.deleteGroupTitleCaps,
    destructive: true,
    content: WarmDialogText(l10n.deleteGroupBody(group.name)),
    actions: [
      warmDialogCancel(context),
      warmDialogConfirm(
        context,
        label: l10n.delete,
        destructive: true,
        onPressed: () async {
          Navigator.of(context).pop();
          final groupRepo = Provider.of<GroupChatRepository>(
            context,
            listen: false,
          );
          await groupRepo.delete(group.id);
        },
      ),
    ],
  );
}

Future<void> massDeleteHomeSelection(
  BuildContext context,
  Set<String> ids, {
  required Set<String> groupIds,
  required int Function() hiddenCount,
  required VoidCallback onDeleted,
}) async {
  final l10n = stringsOf(context);
  final repo = Provider.of<CharacterRepository>(context, listen: false);
  final groupRepo = Provider.of<GroupChatRepository>(context, listen: false);
  final cards = repo.characters.where((c) {
    final id = c.imagePath != null
        ? path.basenameWithoutExtension(c.imagePath!)
        : c.name.replaceAll(RegExp(r'[^\w\s]'), '').replaceAll(' ', '_');
    return ids.contains(id);
  }).toList();
  final groups = groupRepo.groups
      .where((g) => groupIds.contains(g.id))
      .toList();
  if (cards.isEmpty && groups.isEmpty) return;

  final total = cards.length + groups.length;
  final kind = cards.isEmpty
      ? 'groups'
      : groups.isEmpty
      ? 'characters'
      : 'items';
  final hidden = hiddenCount();
  await runHomeMassDelete(
    context,
    cards,
    groups: groups,
    title: l10n.deleteBulkTitle(total, kind),
    message: l10n.deleteBulkMessage(
      total,
      hidden > 0 ? 'true' : 'false',
      hidden,
    ),
    afterDelete: () async => onDeleted(),
  );
}

Future<void> runHomeMassDelete(
  BuildContext context,
  List<CharacterCard> cards, {
  List<GroupChat> groups = const [],
  required String title,
  required String message,
  Future<void> Function()? afterDelete,
}) async {
  final l10n = stringsOf(context);
  final confirmed = await showTypeDeleteDialog(
    context,
    title: title,
    message: message,
  );
  if (!confirmed || !context.mounted) return;

  final repo = Provider.of<CharacterRepository>(context, listen: false);
  final worldRepo = Provider.of<WorldRepository>(context, listen: false);
  final storage = Provider.of<StorageService>(context, listen: false);
  final groupRepo = Provider.of<GroupChatRepository>(context, listen: false);
  final total = cards.length + groups.length;

  final progress = ValueNotifier<int>(0);
  showDialog<void>(
    context: context,
    barrierDismissible: false,
    builder: (ctx) => AlertDialog(
      backgroundColor: AppColors.surfaceOf(ctx),
      content: ValueListenableBuilder<int>(
        valueListenable: progress,
        builder: (ctx, done, _) => Row(
          children: [
            const SizedBox(
              width: 22,
              height: 22,
              child: CircularProgressIndicator(strokeWidth: 2.5),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                l10n.deletingProgress(done, total),
                style: TextStyle(color: AppColors.textPrimary(ctx)),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  var deleted = 0;
  try {
    deleted = await repo.deleteCharacters(
      cards,
      worldRepo: worldRepo,
      chatsDir: storage.chatsDir,
      onProgress: (done, _) => progress.value = done,
    );
    var groupsDone = 0;
    for (final g in groups) {
      await groupRepo.delete(g.id);
      groupsDone++;
      deleted++;
      progress.value = cards.length + groupsDone;
    }
    await afterDelete?.call();
  } finally {
    if (context.mounted) Navigator.of(context, rootNavigator: true).pop();
    progress.dispose();
  }
  if (context.mounted) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.deletedItems(deleted))));
  }
}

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
import 'package:provider/provider.dart';

import 'package:front_porch_ai/models/models.dart';
import 'package:front_porch_ai/services/group_card_importer.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/ui/theme/app_colors.dart';
import 'package:front_porch_ai/ui/widgets/widgets.dart';
import 'package:front_porch_ai/utils/utils.dart';
import 'package:front_porch_ai/l10n/strings.dart';

Future<void> exportHomeCharacterPng(
  BuildContext context,
  CharacterCard character,
) async {
  final l10n = stringsOf(context);
  String? outputFile = await GuardedPicker.saveFromBuilder(
    context,
    category: PickerPrefs.catExport,
    dialogTitle: l10n.exportCharCardDlg,
    fileName: '${character.name}.png',
    type: FileType.custom,
    allowedExtensions: ['png'],
    writeTemp: (path) async {
      final v2Service = V2CardService();
      final cover = Provider.of<CharacterRepository>(
        context,
        listen: false,
      ).coverImageFileFor(character);
      await v2Service.saveCardAsPng(
        character,
        path,
        cover?.path ?? character.imagePath,
      );
    },
  );

  if (outputFile != null) {
    try {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.exportedTo(outputFile))));
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.exportFailed(e))));
      }
    }
  }
}

Future<void> exportHomeCharacterJson(
  BuildContext context,
  CharacterCard character,
) async {
  final l10n = stringsOf(context);
  final safeName = character.name.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
  String? outputFile = await GuardedPicker.saveFromBuilder(
    context,
    category: PickerPrefs.catExport,
    dialogTitle: l10n.exportCharJsonDlg,
    fileName: '$safeName.json',
    type: FileType.custom,
    allowedExtensions: ['json'],
    writeTemp: (path) => V2CardService().saveCardAsJson(character, path),
  );

  if (outputFile == null) return;

  try {
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.exportedTo(outputFile))));
    }
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.exportFailed(e))));
    }
  }
}

Future<void> importHomeGroupCard(
  BuildContext context,
  File file,
  GroupCard groupCard,
) async {
  final l10n = stringsOf(context);
  final groups = Provider.of<GroupChatRepository>(context, listen: false);
  final storage = Provider.of<StorageService>(context, listen: false);
  final db = liveDatabase(context);
  final result = await GroupCardImporter(
    groups,
    storage,
    db,
  ).importCard(groupCard);
  if (!context.mounted) return;
  if (!result.created) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.groupImportFailed)));
    return;
  }
  final msg = result.failCount > 0
      ? l10n.groupPartialImport(
          result.failCount,
          result.groupName,
          result.successCount,
        )
      : l10n.groupImported(result.successCount, result.groupName);
  ScaffoldMessenger.of(context).showSnackBar(
    result.failCount > 0
        ? SnackBar(
            content: Text(
              msg,
              style: TextStyle(color: AppColors.onAccentOf(context)),
            ),
            backgroundColor: AppColors.porchAmberOf(context),
          )
        : porchSnackBar(context, msg),
  );
}

Future<void> extractHomeGroupCharacters(
  BuildContext context,
  GroupChat group,
) async {
  final l10n = stringsOf(context);
  final charRepo = Provider.of<CharacterRepository>(context, listen: false);

  final groupRepo = Provider.of<GroupChatRepository>(context, listen: false);
  final storage = Provider.of<StorageService>(context, listen: false);
  final folders = Provider.of<FolderService>(context, listen: false);
  final members = await groupRepo.getMembersForGroup(group.id);

  if (members.isEmpty) {
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.noCharsInGroup)));
    }
    return;
  }

  final extracted = await GroupMemberExtractor(
    groupRepo,
    storage,
    charRepo,
    folders,
  ).extract(group.id);

  if (context.mounted) {
    final msg = l10n.extractedIndividuals(extracted);
    ScaffoldMessenger.of(context).showSnackBar(porchSnackBar(context, msg));
  }
}

Future<void> exportHomeGroupCard(BuildContext context, GroupChat group) async {
  final l10n = stringsOf(context);
  final groupRepo = Provider.of<GroupChatRepository>(context, listen: false);
  final storage = Provider.of<StorageService>(context, listen: false);
  final db = liveDatabase(context);

  final members = await groupRepo.getMembersForGroup(group.id);

  if (members.isEmpty) {
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.emptyGroupExport)));
    }
    return;
  }

  final safeName = group.name.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
  String? outputFile = await GuardedPicker.saveFromBuilder(
    context,
    category: PickerPrefs.catExport,
    dialogTitle: l10n.exportGroupCardDlg,
    fileName: '$safeName.group.png',
    type: FileType.custom,
    allowedExtensions: ['png'],
    writeTemp: (path) => GroupCardExporter(
      groupRepo,
      storage,
      db,
      Provider.of<WorldRepository>(context, listen: false),
    ).exportToFile(group, path),
  );

  if (outputFile != null) {
    try {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.groupCardExported(outputFile))),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.groupExportFailed(e))));
      }
    }
  }
}

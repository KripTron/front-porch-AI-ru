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
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:path/path.dart' as path;
import 'package:provider/provider.dart';

import 'package:front_porch_ai/services/porch/porch.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/ui/theme/app_colors.dart';
import 'package:front_porch_ai/ui/widgets/widgets.dart';
import 'package:front_porch_ai/utils/utils.dart';
import 'package:front_porch_ai/l10n/strings.dart';

Future<void> exportHomeSelectionPorch(
  BuildContext context,
  Set<String> selectedIds, {
  required bool groupsLeftOut,
  required VoidCallback onSaved,
}) async {
  final l10n = stringsOf(context);
  final repo = Provider.of<CharacterRepository>(context, listen: false);
  final cards = [
    for (final c in repo.characters)
      if (selectedIds.contains(c.stableGroupId)) c,
  ];
  if (cards.isEmpty) {
    await _porchMessage(context, l10n.nothingToExport, l10n.pickAtLeastOne);
    return;
  }
  final exporter = PorchExporter(
    repo: repo,
    chat: Provider.of<ChatService>(context, listen: false),
    storage: Provider.of<StorageService>(context, listen: false),
  );
  final out = await _withPorchProgress(
    context,
    l10n.exportingCharacters,
    l10n.exportFailedWords,
    (progress) => exporter.exportCards(cards, onProgress: progress),
  );
  if (out == null || !context.mounted) return;
  final ext = out.fileName.endsWith('.$kPorchPackExtension')
      ? kPorchPackExtension
      : kPorchExtension;
  final saved = await GuardedPicker.saveFile(
    context,
    category: PickerPrefs.catExport,
    bytes: out.bytes,
    dialogTitle: l10n.saveCharactersDlg,
    fileName: out.fileName,
    type: FileType.custom,
    allowedExtensions: [ext],
  );
  if (saved == null || !context.mounted) return;
  onSaved();
  final n = cards.length;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        l10n.exportNotice(
          n,
          path.basename(saved),
          groupsLeftOut ? 'true' : 'false',
        ),
      ),
    ),
  );
}

Future<void> importHomePorchFiles(BuildContext context) async {
  final l10n = stringsOf(context);
  final picked = await GuardedPicker.pickFiles(
    context,
    category: PickerPrefs.catImport,
    dialogTitle: l10n.importPorchDlg,
    type: FileType.custom,
    allowedExtensions: const [kPorchExtension, kPorchPackExtension],
    allowMultiple: true,
  );
  if (picked == null || picked.files.isEmpty || !context.mounted) return;
  await _importPorch(context, [
    for (final f in picked.files) (name: f.name, read: f.readAsBytes),
  ]);
}

Future<void> importHomePorchPaths(BuildContext context, List<String> paths) =>
    _importPorch(context, [
      for (final p in paths)
        (name: path.basename(p), read: () => File(p).readAsBytes()),
    ]);

Future<void> _importPorch(
  BuildContext context,
  List<({String name, Future<Uint8List> Function() read})> files,
) async {
  final l10n = stringsOf(context);
  final importer = PorchImporter(
    repo: Provider.of<CharacterRepository>(context, listen: false),
    chat: Provider.of<ChatService>(context, listen: false),
  );
  final report = await _withPorchProgress(
    context,
    l10n.importingCharacters,
    l10n.importFailedWords,
    (progress) async => importer.importFiles([
      for (final f in files) (name: f.name, bytes: await f.read()),
    ], onProgress: progress),
  );
  if (report == null || !context.mounted) return;
  await _porchMessage(
    context,
    report.imported.isEmpty ? l10n.nothingNewImported : l10n.charactersImported,
    report.message,
  );
}

Future<T?> _withPorchProgress<T>(
  BuildContext context,
  String title,
  String failedWords,
  Future<T> Function(void Function(int done, int total, String name)) work,
) async {
  final l10n = stringsOf(context);
  final status = ValueNotifier<String>(l10n.startingStatus);
  final fraction = ValueNotifier<double?>(null);
  final dialog = showWarmDialog<void>(
    context,
    title: title,
    icon: Icons.inventory_2_outlined,
    accent: AppColors.porchHoneyOf(context),
    barrierDismissible: false,
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ValueListenableBuilder<double?>(
          valueListenable: fraction,
          builder: (ctx, v, _) => LinearProgressIndicator(
            value: v,
            color: AppColors.porchHoneyOf(ctx),
            backgroundColor: AppColors.surfaceContainerOf(ctx),
          ),
        ),
        const SizedBox(height: 12),
        ValueListenableBuilder<String>(
          valueListenable: status,
          builder: (_, s, _) => WarmDialogText(s),
        ),
      ],
    ),
  );
  T? result;
  String? failure;
  try {
    result = await work((done, total, name) {
      fraction.value = total == 0 ? null : done / total;
      status.value = name.isEmpty
          ? l10n.finishingStatus
          : l10n.progressLine(done + 1, name, total);
    });
  } on PorchRefused catch (e) {
    failure = e.message;
  } catch (e) {
    debugPrint('[porch] $title failed: $e');
    failure = failedWords;
  }
  if (context.mounted) {
    Navigator.of(context).pop();
    await dialog;
  }
  status.dispose();
  fraction.dispose();
  if (failure != null && context.mounted) {
    await _porchMessage(context, l10n.workStoppedTitle(title), failure);
  }
  return result;
}

Future<void> _porchMessage(BuildContext context, String title, String message) {
  final l10n = stringsOf(context);
  return showWarmDialog<void>(
    context,
    title: title,
    icon: Icons.inventory_2_outlined,
    accent: AppColors.porchHoneyOf(context),
    width: 400,
    content: WarmDialogText(message),
    actions: [warmDialogCancel(context, label: l10n.ok)],
  );
}

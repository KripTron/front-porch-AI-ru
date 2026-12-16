// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:flutter/material.dart';

import 'package:front_porch_ai/l10n/strings.dart';
import 'package:front_porch_ai/models/models.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/services/world_chain.dart';
import 'package:front_porch_ai/ui/theme/app_colors.dart';

import 'chat_places_panel.picker.dart';

class ChatPlaceEmptySettingCard extends StatelessWidget {
  const ChatPlaceEmptySettingCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = stringsOf(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.borderOf(context).withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.placesNoSettingYet,
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textPrimary(context)),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.placesPickPlaceHint,
            style: TextStyle(fontSize: 10.5, height: 1.3, color: AppColors.textTertiary(context)),
          ),
        ],
      ),
    );
  }
}

class ChatPlaceSettingCard extends StatelessWidget {
  final ChatService chat;
  final World world;
  final List<String> loreIds;
  final WorldRepository? worlds;

  const ChatPlaceSettingCard({super.key, required this.chat, required this.world, required this.loreIds, this.worlds});

  @override
  Widget build(BuildContext context) {
    final l10n = stringsOf(context);
    final repo = worlds;
    List<String> liveLore() => chat.chatLoreWorldIds;
    String? livePrimary() => chat.chatPrimaryWorldId;
    final parentId = world.parentWorldId;
    final parentWorld = (repo == null || parentId == null || parentId.isEmpty) ? null : repo.worldById(parentId);
    final reach = repo == null ? const <World>[] : reachablePlaces(world, repo.placeWorlds, repo.worldById);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(10, 8, 6, 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.formAccentOf(context).withValues(alpha: 0.10),
        border: Border.all(color: AppColors.formAccentOf(context).withValues(alpha: 0.40)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ChatPlaceRolePill(label: l10n.placesRoleSetting, accent: true),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  world.name,
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.textPrimary(context)),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                tooltip: l10n.placesMoveToLoreTooltip,
                visualDensity: VisualDensity.compact,
                icon: Icon(Icons.arrow_downward, size: 16, color: AppColors.textTertiary(context)),
                onPressed: chat.isGenerating
                    ? null
                    : () async {
                        final ok = await confirmChatPlaceChange(context, title: l10n.placesMoveToLoreConfirmTitle, body: l10n.placesMoveToLoreConfirmBody);
                        if (!ok) return;
                        await chat.setChatPlaceSlots(
                          primaryId: null,
                          loreIds: [
                            world.id,
                            for (final l in liveLore())
                              if (l != world.id) l,
                          ],
                        );
                      },
              ),
              IconButton(
                tooltip: l10n.placesRemoveSetting,
                visualDensity: VisualDensity.compact,
                icon: Icon(Icons.close, size: 16, color: AppColors.textTertiary(context)),
                onPressed: chat.isGenerating
                    ? null
                    : () async {
                        await chat.setChatPlaceSlots(primaryId: null, loreIds: liveLore());
                      },
              ),
            ],
          ),
          if (parentWorld != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 2, 8, 0),
              child: Text(l10n.placesInsideName(parentWorld.name), style: TextStyle(fontSize: 10.5, color: AppColors.textTertiary(context))),
            ),
          if (repo != null && reach.length > 1)
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 6, 8, 0),
              child: DropdownButtonFormField<String>(
                key: const Key('place-move-scene'),
                // ignore: deprecated_member_use
                value: world.id,
                isExpanded: true,
                menuMaxHeight: 320,
                dropdownColor: AppColors.surfaceContainerOf(context),
                decoration: InputDecoration(
                  isDense: true,
                  labelText: l10n.placesMoveSceneLabel,
                  labelStyle: TextStyle(fontSize: 10.5, color: AppColors.textTertiary(context)),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(color: AppColors.borderOf(context).withValues(alpha: 0.5)),
                  ),
                ),
                style: TextStyle(fontSize: 11.5, color: AppColors.textPrimary(context)),
                items: [
                  for (final r in reach)
                    DropdownMenuItem(
                      value: r.id,
                      child: Text(r.id == world.id ? l10n.placesHereSuffix(r.name) : r.name, overflow: TextOverflow.ellipsis),
                    ),
                ],
                onChanged: chat.isGenerating
                    ? null
                    : (id) async {
                        if (id == null) return;
                        final old = livePrimary() ?? world.id;
                        if (id == old) return;
                        final target = repo.worldById(id);
                        if (target == null) return;
                        await chat.setChatPlaceSlots(
                          primaryId: target.id,
                          loreIds: [
                            old,
                            for (final l in liveLore())
                              if (l != target.id && l != old) l,
                          ],
                        );
                      },
              ),
            ),
          if (repo != null && reach.length > 1)
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 4, 8, 0),
              child: Text(
                l10n.placesOldPlaceStays,
                style: TextStyle(fontSize: 10, color: AppColors.textTertiary(context), height: 1.3),
              ),
            ),
        ],
      ),
    );
  }
}

class ChatPlaceLoreTile extends StatelessWidget {
  final int index;
  final World world;
  final ChatService chat;
  final String? primaryId;
  final List<String> loreIds;
  final String? insideName;

  const ChatPlaceLoreTile({
    super.key,
    required this.index,
    required this.world,
    required this.chat,
    required this.primaryId,
    required this.loreIds,
    this.insideName,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = stringsOf(context);
    final inside = insideName;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 4, 4, 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.borderOf(context).withValues(alpha: 0.45)),
        ),
        child: Row(
          children: [
            ReorderableDragStartListener(
              index: index,
              child: Icon(Icons.drag_handle, size: 16, color: AppColors.textTertiary(context)),
            ),
            const SizedBox(width: 6),
            ChatPlaceRolePill(label: l10n.placesRoleLore, accent: false),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    world.name,
                    style: TextStyle(fontSize: 12, color: AppColors.textPrimary(context)),
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (inside != null)
                    Text(
                      l10n.placesInsideName(inside),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 10, color: AppColors.textTertiary(context)),
                    ),
                ],
              ),
            ),
            IconButton(
              tooltip: l10n.placesUseAsSetting,
              visualDensity: VisualDensity.compact,
              icon: Icon(Icons.arrow_upward, size: 16, color: AppColors.textTertiary(context)),
              onPressed: chat.isGenerating
                  ? null
                  : () async {
                      final livePrimary = chat.chatPrimaryWorldId;
                      final nextLore = [
                        ?livePrimary,
                        for (final id in chat.chatLoreWorldIds)
                          if (id != world.id) id,
                      ];
                      if (livePrimary != null) {
                        final ok = await confirmChatPlaceChange(
                          context,
                          title: l10n.placesReplaceSettingTitle,
                          body: l10n.placesReplaceSettingBody(world.name),
                        );
                        if (!ok) return;
                      }
                      await chat.setChatPlaceSlots(primaryId: world.id, loreIds: nextLore);
                    },
            ),
            IconButton(
              tooltip: l10n.directorCastRemove,
              visualDensity: VisualDensity.compact,
              icon: Icon(Icons.close, size: 16, color: AppColors.textTertiary(context)),
              onPressed: chat.isGenerating
                  ? null
                  : () async {
                      await chat.setChatPlaceSlots(
                        primaryId: chat.chatPrimaryWorldId,
                        loreIds: [
                          for (final id in chat.chatLoreWorldIds)
                            if (id != world.id) id,
                        ],
                      );
                    },
            ),
          ],
        ),
      ),
    );
  }
}

class ChatPlaceRolePill extends StatelessWidget {
  final String label;
  final bool accent;

  const ChatPlaceRolePill({super.key, required this.label, required this.accent});

  @override
  Widget build(BuildContext context) {
    final color = accent ? AppColors.formAccentOf(context) : AppColors.textTertiary(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        color: accent ? color.withValues(alpha: 0.18) : Colors.transparent,
        border: Border.all(color: color.withValues(alpha: accent ? 0.55 : 0.45)),
      ),
      child: Text(
        label,
        style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 0.4, color: color),
      ),
    );
  }
}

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
import 'package:front_porch_ai/l10n/strings.dart';
import 'sidebar_navigation_item.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:provider/provider.dart';
import 'package:front_porch_ai/ui/theme/theme.dart';
import 'package:front_porch_ai/providers/app_state.dart';
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/ui/dialogs/update_dialog.dart';
import 'package:front_porch_ai/ui/image_studio/home_image_studio.dart';
import 'package:front_porch_ai/ui/pages/pages.dart';
import 'package:front_porch_ai/ui/widgets/sidebar_width.dart';
import 'package:front_porch_ai/ui/widgets/unsaved_changes_guard.dart';
import 'package:front_porch_ai/ui/widgets/version_chip.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  static List<String> labelsFor(BuildContext context) {
    final l10n = stringsOf(context);
    return [
      l10n.navHome,
      l10n.navImageStudio,
      l10n.navStoop,
      l10n.navAiCreator,
      l10n.navCreateCharacter,
      l10n.navCreateGroup,
      l10n.navManageModels,
      l10n.settings,
      l10n.navUserPersona,
      l10n.navWorlds,
      l10n.navBackups,
      l10n.navDiscord,
      l10n.navCoffee,
    ];
  }

  Future<void> _goTo(BuildContext context, AppState appState, int index) async {
    if (index != appState.selectedIndex &&
        !await UnsavedChanges.instance.confirmLeave(context)) {
      return;
    }
    appState.setIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context);
    final theme = Theme.of(context);

    return Container(
      width: sidebarWidthFor(context, labelsFor(context)),
      color: AppColors.backgroundOf(context),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                'FRONT PORCH AI',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SidebarNavigationItem(
                    icon: Icons.home_outlined,
                    label: stringsOf(context).navHome,
                    isSelected: appState.selectedIndex == 0,
                    onTap: () => _goTo(context, appState, 0),
                  ),
                  SidebarNavigationItem(
                    icon: Icons.auto_awesome,
                    label: stringsOf(context).navImageStudio,
                    isSelected: false,
                    onTap: () => showHomeImageStudio(context),
                  ),
                  InkWell(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const RepositoryPage()),
                    ),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      decoration: BoxDecoration(
                        color: NavColors.stoopWashOf(context),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 12.0,
                        horizontal: 12.0,
                      ),
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 4.0,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.travel_explore,
                            color: NavColors.stoopOf(context),
                            size: 22,
                          ),
                          const SizedBox(width: 12),
                          Flexible(
                            child: Text(
                              stringsOf(context).navStoop,
                              style: TextStyle(
                                color: NavColors.stoopOf(context),
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => CharacterCreatorPage()),
                    ),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      decoration: BoxDecoration(
                        color: NavColors.creatorWash,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 12.0,
                        horizontal: 12.0,
                      ),
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 4.0,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.psychology,
                            color: NavColors.creatorOf(context),
                            size: 22,
                          ),
                          const SizedBox(width: 12),
                          Flexible(
                            child: Text(
                              stringsOf(context).navAiCreator,
                              style: TextStyle(
                                color: NavColors.creatorOf(context),
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SidebarNavigationItem(
                    icon: Icons.add_circle_outline,
                    label: stringsOf(context).navCreateCharacter,
                    isSelected: appState.selectedIndex == 1,
                    onTap: () => _goTo(context, appState, 1),
                  ),
                  InkWell(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => const CreateGroupChatPage(),
                      ),
                    ),
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      decoration: BoxDecoration(
                        color: NavColors.groupChatWash,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 12.0,
                        horizontal: 12.0,
                      ),
                      margin: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 4.0,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.group_add,
                            color: NavColors.groupChat,
                            size: 22,
                          ),
                          const SizedBox(width: 12),
                          Flexible(
                            child: Text(
                              stringsOf(context).navCreateGroup,
                              style: TextStyle(
                                color: NavColors.groupChat,
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SidebarNavigationItem(
                    icon: Icons.dns_outlined,
                    label: stringsOf(context).navManageModels,
                    isSelected: appState.selectedIndex == 2,
                    onTap: () => _goTo(context, appState, 2),
                  ),
                  SidebarNavigationItem(
                    icon: Icons.settings_outlined,
                    label: stringsOf(context).settings,
                    isSelected: appState.selectedIndex == 3,
                    onTap: () => _goTo(context, appState, 3),
                  ),
                  SidebarNavigationItem(
                    icon: Icons.person_outline,
                    label: stringsOf(context).navUserPersona,
                    isSelected: appState.selectedIndex == 4,
                    onTap: () => _goTo(context, appState, 4),
                  ),
                  SidebarNavigationItem(
                    icon: Icons.public_outlined,
                    label: stringsOf(context).navWorlds,
                    isSelected: appState.selectedIndex == 5,
                    onTap: () => _goTo(context, appState, 5),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 4.0,
                    ),
                    child: InkWell(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => const BackupsPage()),
                      ),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 12.0,
                          horizontal: 12.0,
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.settings_backup_restore,
                              color: AppColors.iconSecondary(context),
                              size: 22,
                            ),
                            const SizedBox(width: 12),
                            Flexible(
                              child: Text(
                                stringsOf(context).navBackups,
                                style: TextStyle(
                                  color: AppColors.textSecondary(context),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 4.0,
                    ),
                    child: InkWell(
                      onTap: () =>
                          launchUrl(Uri.parse('https://discord.gg/e4tET6rpdv')),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 12.0,
                          horizontal: 12.0,
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.discord,
                              color: NavColors.discord,
                              size: 22,
                            ),
                            const SizedBox(width: 12),
                            Flexible(
                              child: Text(
                                stringsOf(context).navDiscord,
                                style: TextStyle(
                                  color: AppColors.textSecondary(context),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 4.0,
                    ),
                    child: InkWell(
                      onTap: () => launchUrl(
                        Uri.parse('https://ko-fi.com/sosukeaizen37411'),
                      ),
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 12.0,
                          horizontal: 12.0,
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.coffee_outlined,
                              color: NavColors.kofi,
                              size: 22,
                            ),
                            const SizedBox(width: 12),
                            Flexible(
                              child: Text(
                                stringsOf(context).navCoffee,
                                style: TextStyle(
                                  color: AppColors.textSecondary(context),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 6, 16, 6),
            child: Consumer<UpdateService>(
              builder: (context, updateService, _) {
                final version = updateService.currentVersion.isNotEmpty
                    ? updateService.displayCurrentVersion
                    : 'v0.0.0';
                return Row(
                  children: [
                    Flexible(child: VersionChip(version: version)),
                    if (updateService.updateAvailable) ...[
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => UpdateDialog.show(context),
                        child: Tooltip(
                          message: stringsOf(context).updateAvailableTooltip,
                          child: Icon(
                            Icons.arrow_circle_up,
                            size: 18,
                            color: StatusColors.successOf(context),
                          ),
                        ),
                      ),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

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
import 'package:front_porch_ai/services/services.dart';
import 'package:front_porch_ai/ui/theme/app_colors.dart';
import 'package:front_porch_ai/ui/widgets/widgets.dart';
import '../sidebar_tokens.dart';

class AuthorNoteSection extends StatefulWidget {
  final ChatService chatService;
  const AuthorNoteSection({super.key, required this.chatService});

  @override
  State<AuthorNoteSection> createState() => _AuthorNoteSectionState();
}

class _AuthorNoteSectionState extends State<AuthorNoteSection> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.chatService.authorNote);
  }

  @override
  void didUpdateWidget(covariant AuthorNoteSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_controller.text != widget.chatService.authorNote) {
      _controller.text = widget.chatService.authorNote;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = stringsOf(context);
    final isGroup = widget.chatService.activeGroup != null;
    final on = widget.chatService.authorNoteEnabled;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Tooltip(
                message: isGroup
                    ? l10n.noteGroupTooltip
                    : l10n.noteCharacterTooltip,
                child: SidebarSubHeader(icon: Icons.sticky_note_2_outlined, label: l10n.authorNoteTitle, accent: AppColors.porchHoneyOf(context)),
              ),
            ),
            SizedBox(
              height: 24,
              child: Tooltip(
                message: on ? l10n.noteSwitchOffTooltip : l10n.noteSwitchOnTooltip,
                child: Switch(
                  key: const Key('author-note-switch'),
                  value: on,
                  activeTrackColor: AppColors.porchAmberOf(context),
                  onChanged: widget.chatService.setAuthorNoteEnabled,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Opacity(key: const Key('author-note-body'), opacity: on ? 1 : 0.45, child: _body(context, on)),
      ],
    );
  }

  Widget _body(BuildContext context, bool on) {
    final l10n = stringsOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTextField(
          controller: _controller,
          maxLines: 4,
          minLines: 2,
          style: TextStyle(color: AppColors.textPrimary(context), fontSize: 12),
          decoration: InputDecoration(
            hintText: l10n.noteInstructionsPlaceholder,
            hintStyle: TextStyle(color: AppColors.textTertiary(context), fontSize: 12),
            filled: true,
            fillColor: AppColors.surfaceContainerOf(context),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.borderOf(context)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.borderOf(context)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(color: AppColors.porchAmberOf(context)),
            ),
            contentPadding: const EdgeInsets.all(10),
          ),
          onChanged: (val) {
            widget.chatService.setAuthorNote(val, strength: widget.chatService.authorNoteStrength);
          },
        ),
        const SizedBox(height: 8),
        Builder(
          builder: (context) {
            final strength = widget.chatService.authorNoteStrength;
            Color sliderColor;
            String tierLabel;
            if (strength <= 3) {
              sliderColor = AppColors.bondMidOf(context);
              tierLabel = l10n.noteTierSubtle;
            } else if (strength <= 7) {
              sliderColor = AppColors.porchAmberOf(context);
              tierLabel = l10n.noteTierModerate;
            } else {
              sliderColor = AppColors.negativeAccentOf(context);
              tierLabel = l10n.noteTierStrong;
            }
            if (!on) {
              sliderColor = AppColors.textTertiary(context);
              tierLabel = l10n.tierOff;
            }
            return Column(
              children: [
                Row(
                  children: [
                    Tooltip(
                      message: l10n.noteTierTooltip,
                      child: Text(l10n.noteStrengthPrefix, style: TextStyle(color: AppColors.textSecondary(context), fontSize: 11)),
                    ),
                    Expanded(
                      child: SliderTheme(
                        data: SliderThemeData(
                          trackHeight: 3,
                          thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                          overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
                          activeTrackColor: sliderColor,
                          inactiveTrackColor: AppColors.borderOf(context).withValues(alpha: 0.3),
                          thumbColor: sliderColor,
                        ),
                        child: Slider(
                          value: strength.toDouble(),
                          min: 1,
                          max: 10,
                          divisions: 9,
                          label: '$strength — $tierLabel',
                          onChanged: on
                              ? (val) {
                                  widget.chatService.setAuthorNote(widget.chatService.authorNote, strength: val.round());
                                }
                              : null,
                        ),
                      ),
                    ),
                    Text(
                      '$strength',
                      style: TextStyle(color: AppColors.textPrimary(context), fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 2),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                        decoration: BoxDecoration(
                          color: sliderColor.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(color: sliderColor.withValues(alpha: 0.3)),
                        ),
                        child: Text(
                          tierLabel,
                          style: TextStyle(color: AppColors.textPrimary(context), fontSize: 10, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

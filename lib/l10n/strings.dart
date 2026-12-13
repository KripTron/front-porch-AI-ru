// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import 'package:flutter/widgets.dart';
import 'app_localizations.dart';
import 'app_localizations_en.dart';

AppLocalizations stringsOf(BuildContext context) =>
    AppLocalizations.of(context) ?? AppLocalizationsEn();

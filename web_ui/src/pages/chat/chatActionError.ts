// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Plain-English reason a transcript action (regenerate, continue, swipe, edit,
// fork, delete, switch chat…) failed. These used to reject into nowhere, so a
// tap that the desktop refused simply did nothing on the phone.

import { ApiError } from '../../api/client';
import { translate } from '../../i18n/language';

/** `what` completes "Couldn't …", e.g. "save your edit". */
export function describeActionFailure(what: string, e: unknown): string {
  const lead = translate('actionFailedLead', { what });
  if (e instanceof ApiError) {
    if (e.status === 401 || e.status === 403) {
      return `${lead} ${translate('actionSessionSuffix')}`;
    }
    if (e.status >= 500) {
      return `${lead} ${translate('actionServerSuffix', { error: e.message })}`;
    }
    return `${lead} ${e.message}`;
  }
  return `${lead} ${translate('actionNoAnswerSuffix')}`;
}

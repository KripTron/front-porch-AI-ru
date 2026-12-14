// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// What to do when GET /api/chat/state fails. Nothing else in the app maps a
// 401 back to the sign-in form, so a revoked session (Account → "Sign out all
// devices") or the 30-day session expiry used to leave the chat page on a
// spinner that never resolves — and on an installed PWA there is no address
// bar to force a reload with. A dead session must land the user on the login
// screen; anything else must at least SAY so, with a way to retry.

import { ApiError } from '../api/client';
import { translate } from '../i18n/language';

export interface ChatLoadFailure {
  /** The server answered "not you" — drop back to the sign-in screen. */
  signedOut: boolean;
  /** Plain-English reason, written for someone who has never seen a status code. */
  message: string;
}

export function describeChatLoadFailure(e: unknown): ChatLoadFailure {
  if (e instanceof ApiError) {
    if (e.status === 401 || e.status === 403) {
      return {
        signedOut: true,
        message: translate('sessionEnded'),
      };
    }
    if (e.status >= 500) {
      return {
        signedOut: false,
        message: translate('appProblemRetry', { error: e.message }),
      };
    }
    return {
      signedOut: false,
      message: translate('chatOpenFailed', { error: e.message }),
    };
  }
  return {
    signedOut: false,
    message:
      translate('unreachable'),
  };
}

// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Dismissible banners above the transcript: an import result, a send that
// never reached the desktop (with its text and a one-tap retry), a
// transcript action the desktop refused, and a reply the user stopped from
// the Realism overlay (with Try again; it stays until the chat moves on).

import { useIntl } from 'react-intl';
type SendError = { text: string; message: string; retrying: boolean };

function Notice({
  children,
  onDismiss,
  alert = false,
}: {
  children: React.ReactNode;
  onDismiss: () => void;
  alert?: boolean;
}) {
  const intl = useIntl();
  const message = (id: string, values?: Record<string, string | number | boolean>) => intl.formatMessage({ id }, values);
  return (
    <div className="chat-import-notice" role={alert ? 'alert' : undefined}>
      {children}
      <button type="button" className="link-btn" aria-label={message('dismiss')} onClick={onDismiss}>
        ✕
      </button>
    </div>
  );
}

export function ChatNotices({
  importNotice,
  onDismissImport,
  sendError,
  onRetrySend,
  onDismissSendError,
  actionError,
  onDismissActionError,
  stoppedReply = null,
  onRetryStopped = () => {},
  onDismissStopped = () => {},
}: {
  importNotice: string;
  onDismissImport: () => void;
  sendError: SendError | null;
  onRetrySend: () => void;
  onDismissSendError: () => void;
  actionError: string | null;
  onDismissActionError: () => void;
  stoppedReply?: { notice: string; canRetry: boolean } | null;
  onRetryStopped?: () => void;
  onDismissStopped?: () => void;
}) {
  const intl = useIntl();
  const message = (id: string, values?: Record<string, string | number | boolean>) => intl.formatMessage({ id }, values);
  return (
    <>
      {importNotice && (
        <Notice onDismiss={onDismissImport}>
          <p>{importNotice}</p>
        </Notice>
      )}
      {sendError && (
        <Notice onDismiss={onDismissSendError} alert>
          <p>
            ⚠️ {sendError.message}
            <br />
            <span className="muted">{message('stillNotSent', { text: sendError.text })}</span>
          </p>
          <button
            type="button"
            className="link-btn"
            disabled={sendError.retrying}
            onClick={onRetrySend}
          >
            {sendError.retrying ? message('sending') : message('tryAgain')}
          </button>
        </Notice>
      )}
      {stoppedReply && (
        <Notice onDismiss={onDismissStopped}>
          <p>{stoppedReply.notice}</p>
          {stoppedReply.canRetry && (
            <button type="button" className="link-btn" onClick={onRetryStopped}>
              {message('tryAgain')}
            </button>
          )}
        </Notice>
      )}
      {actionError && (
        <Notice onDismiss={onDismissActionError} alert>
          <p>⚠️ {actionError}</p>
        </Notice>
      )}
    </>
  );
}

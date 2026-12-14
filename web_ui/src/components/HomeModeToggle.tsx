// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Home's mode switch, as on the desktop (home_mode_toggle.dart): Chats and
// Porch Stories, leading the Home toolbar and the Stories shelf. Labels drop
// to icons on a narrow screen and stay as tooltips.

import { useNavigate } from 'react-router-dom';
import { useIntl } from 'react-intl';

export function HomeModeToggle({ mode }: { mode: 'chats' | 'stories' }) {
  const navigate = useNavigate();
  const intl = useIntl();
  const message = (id: string) => intl.formatMessage({ id });
  const item = (key: 'chats' | 'stories', labelKey: string, icon: string, to: string) => (
    <button
      key={key}
      type="button"
      className={mode === key ? 'mode-btn active' : 'mode-btn'}
      aria-pressed={mode === key}
      title={message(labelKey)}
      onClick={() => mode !== key && navigate(to)}
    >
      <span aria-hidden>{icon}</span>
      <span className="mode-label">{message(labelKey)}</span>
    </button>
  );
  return (
    <div className="home-mode-toggle" role="group" aria-label={message('homeView')} data-testid="home-mode-toggle">
      {item('chats', 'chatsView', '💬', '/')}
      {item('stories', 'porchStories', '📖', '/stories')}
    </div>
  );
}

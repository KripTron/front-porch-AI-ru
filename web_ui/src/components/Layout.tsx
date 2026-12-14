// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import { useEffect, useState, type ReactNode } from 'react';
import { useIntl } from 'react-intl';
import { Link, NavLink, useLocation, useNavigate } from 'react-router-dom';
import { api } from '../api/client';
import { useAuth } from '../auth/AuthContext';
import { useLayout } from '../hooks/useBreakpoint';

const NAV: { to?: string; href?: string; labelKey: string; icon: string; end?: boolean }[] = [
  { to: '/', labelKey: 'navHome', icon: '🏠', end: true },
  { to: '/images', labelKey: 'navImageStudio', icon: '🖼️' },
  { to: '/stoop', labelKey: 'navStoop', icon: '🏘️' },
  { to: '/create-ai', labelKey: 'navAiCreator', icon: '✨', end: true },
  { to: '/create', labelKey: 'navCreateCharacter', icon: '➕', end: true },
  { to: '/create-group', labelKey: 'navCreateGroup', icon: '👥', end: true },
  { to: '/models', labelKey: 'navManageModels', icon: '🧠' },
  { to: '/settings', labelKey: 'settings', icon: '🎛️' },
  { to: '/persona', labelKey: 'navUserPersona', icon: '👤' },
  { to: '/worlds', labelKey: 'navWorlds', icon: '🗺️' },
  { to: '/backups', labelKey: 'navBackups', icon: '💾' },
  { href: 'https://discord.gg/e4tET6rpdv', labelKey: 'navDiscord', icon: '💬' },
  { href: 'https://ko-fi.com/sosukeaizen37411', labelKey: 'navCoffee', icon: '☕' },
  { to: '/account', labelKey: 'navAccount', icon: '⚙️' },
];

export function Layout({ children }: { children: ReactNode }) {
  const intl = useIntl();
  const message = (id: string) => intl.formatMessage({ id });
  const { setAuthenticated } = useAuth();
  const { wide, bp } = useLayout();
  const navigate = useNavigate();
  const location = useLocation();
  const [drawerOpen, setDrawerOpen] = useState(false);

  useEffect(() => {
    document.documentElement.dataset.layout = bp;
  }, [bp]);

  const logout = async () => {
    try {
      await api.post('/api/auth/logout');
    } catch {
      /* ignore */
    }
    setAuthenticated(false);
    navigate('/');
  };

  const navItem = ({ isActive }: { isActive: boolean }) =>
    isActive ? 'nav-item active' : 'nav-item';

  const links = (onPick?: () => void) => (
    <nav className="side-links">
      {NAV.map((n) =>
        n.to ? (
          <NavLink key={n.to} to={n.to} end={n.end} className={navItem} onClick={onPick}>
            <span className="nav-icon" aria-hidden>{n.icon}</span>
            <span className="nav-label">{intl.formatMessage({ id: n.labelKey })}</span>
          </NavLink>
        ) : (
          <a key={n.href} className="nav-item" href={n.href} target="_blank" rel="noopener noreferrer" onClick={onPick}>
            <span className="nav-icon" aria-hidden>{n.icon}</span>
            <span className="nav-label">{intl.formatMessage({ id: n.labelKey })}</span>
          </a>
        ),
      )}
    </nav>
  );

  const footer = (
    <div className="side-footer">
      <button className="side-logout link-btn" onClick={logout}>{message('logout')}</button>
    </div>
  );

  if (location.pathname.startsWith('/chat')) {
    return (
      <div className="app-shell cols">
        <main className="app-main">{children}</main>
      </div>
    );
  }

  if (wide) {
    return (
      <div className="app-shell cols">
        <aside className="side-nav">
          <Link to="/" className="side-brand">Front Porch AI</Link>
          {links()}
          {footer}
        </aside>
        <main className="app-main">{children}</main>
      </div>
    );
  }

  return (
    <div className="app-shell">
      <header className="app-header">
        <button className="hamburger icon-btn" aria-label={message('openMenu')} onClick={() => setDrawerOpen(true)}>
          ☰
        </button>
        <Link to="/" className="app-title">Front Porch AI</Link>
      </header>
      <main className="app-content">{children}</main>
      {drawerOpen && (
        <div className="drawer-backdrop nav-backdrop" onClick={() => setDrawerOpen(false)}>
          <aside className="side-nav nav-drawer" onClick={(e) => e.stopPropagation()}>
            <div className="drawer-head">
              <Link to="/" className="side-brand" onClick={() => setDrawerOpen(false)}>Front Porch AI</Link>
              <button className="icon-btn" aria-label={message('closeMenu')} onClick={() => setDrawerOpen(false)}>
                ✕
              </button>
            </div>
            {links(() => setDrawerOpen(false))}
            {footer}
          </aside>
        </div>
      )}
    </div>
  );
}

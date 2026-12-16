// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
//
// Chaos, pockets/wardrobe, and NSFW — the realism-adjacent tool sections.
// Scene & time stays in ChatTools.tsx: ChatTools.clock.test.tsx reads that
// file for the clockRunning chevron pin. Exported as three pieces so the
// shell can keep desktop section order (pockets before chaos, NSFW last).

import { useIntl } from 'react-intl';
import { api } from '../api/client';
import { arousalTierLabel, heatTierLabel } from '../i18n/nsfw_tier_labels';
import { PocketAddRow } from './PocketAddRow';
import { Toggle, type ToolsState, type ToolsToggle } from './ChatToolsShared';

export function ChatToolsPockets({
  t,
  toggle,
  pocketRemove,
  pocketAdd,
}: {
  t: ToolsState;
  toggle: ToolsToggle;
  pocketRemove: (section: string, index: number) => void;
  pocketAdd: (section: string, name: string, gift: boolean, correction?: boolean, ownerId?: string | null) => void;
}) {
  const intl = useIntl();
  const knows = typeof t.pocketsSwitch === 'boolean';
  if (!t.pockets && !knows) return null;
  const allowed = t.pocketsAllowed !== false;
  const on = typeof t.pocketsSwitch === 'boolean' ? t.pocketsSwitch : true;
  const who = (t.pocketsName ?? intl.formatMessage({ id: 'pocketsNameFallbackLower' })).trim() || intl.formatMessage({ id: 'pocketsNameFallbackLower' });
  const set = (v: boolean) => {
    if (!v) {
      const ok = window.confirm(
        intl.formatMessage({ id: 'pocketsGateConfirmWithName' }, { name: who }),
      );
      if (!ok) return;
    }
    toggle(t.pocketsMemberId ? 'memberPockets' : 'pockets', v, t.pocketsMemberId ? { id: t.pocketsMemberId } : undefined);
  };
  const worn = t.pockets?.worn ?? [];
  const carrying = t.pockets?.carrying ?? [];
  const setAside = t.pockets?.set_aside ?? [];
  const label = (i: { name: string; state?: string }) =>
    i.state ? `${i.name} (${i.state})` : i.name;
  return (
    <details className="tool-section" open>
      <summary>{intl.formatMessage({ id: 'pocketsWardrobeLabel' })}</summary>
      <div className="tool-body">
        {knows && (
          <label className="tool-toggle">
            <span>{intl.formatMessage({ id: 'pocketsWardrobeLabel' })}</span>
            <input
              type="checkbox"
              aria-label={intl.formatMessage({ id: 'pocketsWardrobeSwitchAria' })}
              checked={on}
              disabled={!allowed}
              onChange={(e) => set(e.target.checked)}
            />
          </label>
        )}
        {knows && !allowed && (
          <div className="muted small">
            {intl.formatMessage({ id: 'pocketsGateOffWeb' })}
          </div>
        )}
        {knows && allowed && !on && (
          <div className="muted small">
            {intl.formatMessage({ id: 'pocketsRetainedNamed' }, { name: who })}
          </div>
        )}
        {t.pockets && (
          <>
            <div className="muted small side-quest-label">{intl.formatMessage({ id: 'pocketsWearing' })}</div>
            <div className="pocket-items">
              {worn.length === 0 ? (
                <span className="pocket-empty">{intl.formatMessage({ id: 'pocketsPutClothesOn' })}</span>
              ) : (
                worn.map((i, n) => (
                  <span className="pocket-item" key={`w${n}`}>
                    {label(i)}
                    <button
                      className="pocket-x"
                      title={intl.formatMessage({ id: 'pocketsRemoveTooltip' })}
                      onClick={() => pocketRemove('worn', n)}
                    >
                      ×
                    </button>
                  </span>
                ))
              )}
            </div>
            {carrying.length > 0 && (
              <>
                <div className="muted small side-quest-label">{intl.formatMessage({ id: 'pocketsCarrying' })}</div>
                <div className="pocket-items">
                  {carrying.map((i, n) => (
                    <span className="pocket-item" key={`c${n}`}>
                      {label(i)}
                      <button
                        className="pocket-x"
                        title={intl.formatMessage({ id: 'pocketsRemoveTooltip' })}
                        onClick={() => pocketRemove('carrying', n)}
                      >
                        ×
                      </button>
                    </span>
                  ))}
                </div>
              </>
            )}
            {setAside.length > 0 && (
              <>
                <div className="muted small side-quest-label">{intl.formatMessage({ id: 'pocketsSetAside' })}</div>
                <div className="pocket-items">
                  {setAside.map((i, n) => (
                    <span className="pocket-item pocket-item-aside" key={`s${n}`}>
                      {label(i)}
                      <button
                        className="pocket-x"
                        title={intl.formatMessage({ id: 'pocketsRemoveTooltip' })}
                        onClick={() => pocketRemove('set_aside', n)}
                      >
                        ×
                      </button>
                    </span>
                  ))}
                </div>
              </>
            )}
            <PocketAddRow onAdd={pocketAdd} ownerId={t.focusedId ?? null} />
          </>
        )}
      </div>
    </details>
  );
}

export function ChatToolsChaos({ t, toggle }: { t: ToolsState; toggle: ToolsToggle }) {
  const intl = useIntl();
  const mid = t.chaos.memberId ?? null;
  const who = mid ? t.chaos.cast?.find((c) => c.memberId === mid)?.name ?? null : null;
  return (
    <details className="tool-section">
      <summary>
        {intl.formatMessage({ id: 'chaosModeLabel' })}{who ? ` · ${who}` : ''}{t.chaos.enabled ? ` · ${t.chaos.pressure}%` : ''}
      </summary>
      <div className="tool-body">
        <Toggle
          label={intl.formatMessage({ id: 'chaosModeLabel' })}
          value={t.chaos.enabled}
          onChange={(v) => toggle(mid ? 'memberChaos' : 'chaos', v, mid ? { id: mid } : undefined)}
        />
        {t.chaos.enabled && (
          <>
            <div className="stat-line"><span>{intl.formatMessage({ id: 'chaosPressureStat' })}</span><span className="muted">{t.chaos.pressure}%{t.chaos.hasPendingEvent ? intl.formatMessage({ id: 'chaosEventReadySuffix' }) : ''}</span></div>
            {t.chaos.adultAllowed && (
              <Toggle
                label={intl.formatMessage({ id: 'chaosAllowNsfw' })}
                value={t.chaos.nsfwEnabled}
                onChange={(v) =>
                  toggle(mid ? 'memberChaosNsfw' : 'chaosNsfw', v, mid ? { id: mid } : undefined)
                }
              />
            )}
            <button
              disabled={t.chaos.hasPendingEvent}
              onClick={() => {
                void api.post('/api/chat/chance-time/spin', mid ? { memberId: mid } : {}).catch(() => {});
              }}
            >
              {t.chaos.hasPendingEvent ? intl.formatMessage({ id: 'chaosEventPending' }) : intl.formatMessage({ id: 'chaosSpinNow' })}
            </button>
            <div className="stat-line">
              <span className="muted">
                {(t.chaos.cooldownTurns ?? 0) > 0
                  ? intl.formatMessage({ id: 'chaosSettlingDown' }, { cooldownTurns: t.chaos.cooldownTurns })
                  : intl.formatMessage({ id: 'chaosBaseLine' }, { base: t.chaos.base ?? 5, growth: t.chaos.growth ?? 5 })}
              </span>
            </div>
          </>
        )}
      </div>
    </details>
  );
}

export function ChatToolsNsfw({ t, toggle }: { t: ToolsState; toggle: ToolsToggle }) {
  const intl = useIntl();
  if (!t.realismEnabled) return null;
  const allowed = t.nsfw.afterglowAllowed;
  if (!allowed && !t.nsfw.cooldownEnabled) return null;
  return (
    <details className="tool-section">
      <summary>{intl.formatMessage({ id: 'afterglowLabel' })}</summary>
      <div className="tool-body">
        {allowed && (
          <Toggle
            label={intl.formatMessage({ id: 'afterglowLabel' })}
            value={t.nsfw.afterglowSwitch ?? t.nsfw.cooldownEnabled}
            onChange={(v) => toggle('nsfwCooldown', v)}
          />
        )}
        {/* In a group, each member's own switch, while the chat's is on
            (desktop Group Settings → Realism, each member's card). */}
        {allowed && t.nsfw.afterglowSwitch && (t.nsfw.members ?? []).map((m) => (
          <Toggle
            key={m.id}
            label={m.name}
            value={m.afterglow}
            onChange={(v) => toggle('memberAfterglow', v, { id: m.id })}
          />
        ))}
        {t.nsfw.cooldownEnabled && (
          <div className="stat-line"><span>{intl.formatMessage({ id: 'lustLabel' })}</span><span className="muted">{arousalTierLabel(t.nsfw.arousalTier)} · {t.nsfw.arousalLevel}</span></div>
        )}
        {t.nsfw.cooldownEnabled && t.nsfw.heatLevel !== undefined && (
          <div className="stat-line"><span>{intl.formatMessage({ id: 'heatLabel' })}</span><span className="muted">{heatTierLabel(t.nsfw.heatTier)} · {t.nsfw.heatLevel}</span></div>
        )}
        {t.nsfw.cooldownEnabled && t.nsfw.refractoryMinutesRemaining > 0 && (
          <div className="stat-line"><span className="muted">{t.nsfw.refractoryLabel}</span></div>
        )}
      </div>
    </details>
  );
}

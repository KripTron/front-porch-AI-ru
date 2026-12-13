// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
import { useState } from 'react';
import { useIntl } from 'react-intl';
import { saveLanguage, useLanguage, type LanguageSettings as Values } from '../i18n/language';
import { SettingRow } from './SettingRow';

export function LanguageSettings() {
  const intl = useIntl();
  const values = useLanguage();
  const [pending, setPending] = useState<keyof Values | null>(null);
  const [error, setError] = useState(false);
  const message = (id: string) => intl.formatMessage({ id });
  const change = async (field: keyof Values, value: string) => {
    setPending(field); setError(false);
    try { await saveLanguage(field, value); } catch { setError(true); } finally { setPending(null); }
  };
  return <section className="language-settings" aria-label={message('language')}>
    <h4>{message('language')}</h4>
    {(['interfaceLanguage', 'generatedContentLanguage', 'speechRecognitionLanguage'] as const).map((field) => <SettingRow key={field} title={message(field)} blurb={field !== 'interfaceLanguage' ? message('languageSupportPending') : undefined}>
      <select className="setting-row-select" aria-label={message(field)} value={values[field]} disabled={pending !== null} onChange={(e) => void change(field, e.target.value)}>
        <option value="en">English</option><option value="ru">Русский</option>{field === 'speechRecognitionLanguage' && <option value="auto">{message('automatic')}</option>}
      </select>
    </SettingRow>)}
    {pending && <p role="status">{message('saving')}</p>}
    {error && <p role="alert">{message('saveError')}</p>}
  </section>;
}

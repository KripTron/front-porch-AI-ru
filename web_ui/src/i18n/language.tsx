// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
import { createContext, useContext, useEffect, useLayoutEffect, useState, type ReactNode } from 'react';
import { createIntl, createIntlCache, IntlProvider } from 'react-intl';
import { api } from '../api/client';
import en from './en.json';
import ru from './ru.json';

const catalogs: Record<'en' | 'ru', Record<keyof typeof en, string>> = { en, ru };

export type LanguageSettings = { interfaceLanguage: 'en' | 'ru'; generatedContentLanguage: 'en' | 'ru'; speechRecognitionLanguage: 'en' | 'ru' | 'auto' };
const cacheKey = 'confirmedInterfaceLanguage';
let revision = 0;
let latestRead = 0;
function cachedLanguage(): 'en' | 'ru' {
  try { return localStorage.getItem(cacheKey) === 'ru' ? 'ru' : 'en'; } catch { return 'en'; }
}
let current: LanguageSettings = { interfaceLanguage: cachedLanguage(), generatedContentLanguage: 'en', speechRecognitionLanguage: 'en' };

const cache = createIntlCache();
// For modules outside the component tree (hooks, error factories) where useIntl is unavailable.
export function translate(id: string, values?: Record<string, string | number | boolean>): string {
  return createIntl({ locale: current.interfaceLanguage, messages: catalogs[current.interfaceLanguage] }, cache).formatMessage({ id }, values);
}
const listeners = new Set<(value: LanguageSettings) => void>();
export const languageRevision = () => revision;
export const beginLanguageRead = () => ({ id: ++latestRead, revision });
export function receiveLanguageRead(value: unknown, token: { id: number; revision: number }): void {
  if (token.id === latestRead) receiveLanguage(value, token.revision);
}
export function receiveLanguage(value: unknown, expected?: number): void {
  if (expected !== undefined && expected !== revision) return;
  if (!value || typeof value !== 'object') return;
  const v = value as Record<string, unknown>;
  if ((v.interfaceLanguage !== 'en' && v.interfaceLanguage !== 'ru') || (v.generatedContentLanguage !== 'en' && v.generatedContentLanguage !== 'ru') || (v.speechRecognitionLanguage !== 'en' && v.speechRecognitionLanguage !== 'ru' && v.speechRecognitionLanguage !== 'auto')) return;
  current = v as LanguageSettings;
  revision++;
  try { localStorage.setItem(cacheKey, current.interfaceLanguage); } catch { /* The host remains authoritative. */ }
  listeners.forEach((listener) => listener(current));
}
const LanguageContext = createContext<LanguageSettings>(current);
export function LanguageProvider({ children }: { children: ReactNode }) {
  const [language, setLanguage] = useState(current);
  useEffect(() => { listeners.add(setLanguage); return () => { listeners.delete(setLanguage); }; }, []);
  useLayoutEffect(() => { document.documentElement.lang = language.interfaceLanguage; }, [language.interfaceLanguage]);
  return <LanguageContext.Provider value={language}><IntlProvider locale={language.interfaceLanguage} messages={catalogs[language.interfaceLanguage]}>{children}</IntlProvider></LanguageContext.Provider>;
}
export const useLanguage = () => useContext(LanguageContext);
export async function saveLanguage(field: keyof LanguageSettings, value: string): Promise<void> {
  const before = revision;
  try {
    const result = await api.post<{ languageSettings: unknown }>('/api/settings', { languageSettings: { [field]: value } });
    if (revision === before) receiveLanguage(result.languageSettings, before);
    else {
      const token = beginLanguageRead();
      const fresh = await api.get<{ languageSettings: unknown }>('/api/settings');
      receiveLanguageRead(fresh.languageSettings, token);
    }
  } catch (error) {
    const token = beginLanguageRead();
    try { const result = await api.get<{ languageSettings: unknown }>('/api/settings'); receiveLanguageRead(result.languageSettings, token); } catch { /* retain last confirmed values */ }
    throw error;
  }
}

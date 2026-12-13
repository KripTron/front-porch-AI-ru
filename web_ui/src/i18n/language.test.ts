// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
import { describe, expect, it, vi } from 'vitest';
import en from './en.json';
import ru from './ru.json';
import { beginLanguageRead, languageRevision, receiveLanguage, receiveLanguageRead, saveLanguage } from './language';
import { api } from '../api/client';
import { parse, TYPE, type MessageFormatElement } from '@formatjs/icu-messageformat-parser';
import { createIntl, createIntlCache } from 'react-intl';
import { readFileSync } from 'node:fs';
import { join } from 'node:path';

function parameters(elements: MessageFormatElement[]): string[] {
  const found = new Set<string>();
  const visit = (nodes: MessageFormatElement[]) => {
    for (const node of nodes) {
      if (node.type === TYPE.literal || node.type === TYPE.pound) continue;
      found.add(`${node.value}:${node.type}`);
      if (node.type === TYPE.plural || node.type === TYPE.select) {
        if (node.type === TYPE.select) found.add(`select-options:${Object.keys(node.options).sort().join(',')}`);
        Object.values(node.options).forEach((option) => visit(option.value));
      } else if (node.type === TYPE.tag) visit(node.children);
    }
  };
  visit(elements);
  return [...found].sort();
}

describe('language catalogs and synchronization', () => {
  it('has the same message keys in both catalogs', () => {
    expect(Object.keys(en).sort()).toEqual(Object.keys(ru).sort());
    for (const key of Object.keys(en) as (keyof typeof en)[]) {
      expect(parameters(parse(en[key])), key).toEqual(parameters(parse(ru[key])));
    }
  });

  it('keeps shared Flutter and web message keys and ICU parameters aligned', () => {
    for (const [locale, catalog] of [['en', en], ['ru', ru]] as const) {
      const arb = JSON.parse(readFileSync(join(process.cwd(), '..', 'lib', 'l10n', `app_${locale}.arb`), 'utf8')) as Record<string, string>;
      const keys = Object.keys(arb).filter((key) => !key.startsWith('@')).sort();
      expect(keys).toEqual(Object.keys(catalog).sort());
      for (const key of Object.keys(catalog) as (keyof typeof en)[]) {
        expect(parameters(parse(catalog[key])), `${locale}:${key}`).toEqual(parameters(parse(arb[key])));
      }
    }
  });

  it('extracts nested plural and select parameters', () => {
    expect(parameters(parse('{count, plural, one {{name}} other {{name}}} {gender, select, male {He} other {They}}'))).toEqual([
      'count:6', 'gender:5', 'name:1', 'select-options:male,other',
    ]);
    expect(parameters(parse('{count, plural, other {{name, select, male {Hi} other {Hello}}}}'))).toEqual([
      'count:6', 'name:5', 'select-options:male,other',
    ]);
  });

  it('uses Russian plural rules and locale-aware number, date and time formats', () => {
    const plural = '{n, plural, one {one} few {few} many {many} other {other}}';
    const intl = createIntl({ locale: 'ru', messages: { plural } }, createIntlCache());
    expect([1, 2, 5, 11, 21].map((n) => intl.formatMessage({ id: 'plural' }, { n }))).toEqual(['one', 'few', 'many', 'many', 'one']);
    expect(intl.formatNumber(1234.5)).toMatch(/1\D234,5/);
    const date = new Date(Date.UTC(2026, 11, 13, 17, 5));
    expect(intl.formatDate(date, { timeZone: 'UTC', year: 'numeric', month: '2-digit', day: '2-digit' })).toBe('13.12.2026');
    expect(intl.formatTime(date, { timeZone: 'UTC', hour: '2-digit', minute: '2-digit', hour12: false })).toBe('17:05');
  });

  it('ignores a stale response and malformed snapshots', () => {
    const old = languageRevision();
    receiveLanguage({ interfaceLanguage: 'ru', generatedContentLanguage: 'en', speechRecognitionLanguage: 'auto' });
    expect(localStorage.getItem('confirmedInterfaceLanguage')).toBe('ru');
    receiveLanguage({ interfaceLanguage: 'en', generatedContentLanguage: 'en', speechRecognitionLanguage: 'en' }, old);
    receiveLanguage({ interfaceLanguage: 'en', generatedContentLanguage: 'invalid', speechRecognitionLanguage: 'en' });
    expect(localStorage.getItem('confirmedInterfaceLanguage')).toBe('ru');
  });

  it('uses the newest started read even if an older read arrives first', () => {
    receiveLanguage({ interfaceLanguage: 'ru', generatedContentLanguage: 'en', speechRecognitionLanguage: 'en' });
    const old = beginLanguageRead();
    const newest = beginLanguageRead();
    const en = { interfaceLanguage: 'en', generatedContentLanguage: 'en', speechRecognitionLanguage: 'en' };
    receiveLanguageRead(en, old);
    expect(localStorage.getItem('confirmedInterfaceLanguage')).toBe('ru');
    receiveLanguageRead({ ...en, interfaceLanguage: 'ru' }, newest);
    expect(localStorage.getItem('confirmedInterfaceLanguage')).toBe('ru');
  });

  it('reconciles with the host after a failed write and allows retry', async () => {
    const english = { interfaceLanguage: 'en', generatedContentLanguage: 'en', speechRecognitionLanguage: 'en' };
    const russian = { ...english, interfaceLanguage: 'ru' };
    const post = vi.spyOn(api, 'post').mockRejectedValueOnce(new Error('offline')).mockResolvedValueOnce({ languageSettings: russian });
    const get = vi.spyOn(api, 'get').mockResolvedValueOnce({ languageSettings: english });
    try {
      await expect(saveLanguage('interfaceLanguage', 'ru')).rejects.toThrow('offline');
      expect(localStorage.getItem('confirmedInterfaceLanguage')).toBe('en');
      await saveLanguage('interfaceLanguage', 'ru');
      expect(post).toHaveBeenLastCalledWith('/api/settings', { languageSettings: { interfaceLanguage: 'ru' } });
      expect(localStorage.getItem('confirmedInterfaceLanguage')).toBe('ru');
    } finally { post.mockRestore(); get.mockRestore(); }
  });

  it('re-reads after a live event overtakes a save response', async () => {
    const en = { interfaceLanguage: 'en', generatedContentLanguage: 'en', speechRecognitionLanguage: 'en' };
    const ru = { ...en, interfaceLanguage: 'ru' };
    let finish!: (value: { languageSettings: typeof ru }) => void;
    const post = vi.spyOn(api, 'post').mockImplementationOnce(() => new Promise((resolve) => { finish = resolve; }));
    const get = vi.spyOn(api, 'get').mockResolvedValueOnce({ languageSettings: ru });
    try {
      const save = saveLanguage('interfaceLanguage', 'ru');
      receiveLanguage(en);
      finish({ languageSettings: ru });
      await save;
      expect(get).toHaveBeenCalledWith('/api/settings');
      expect(localStorage.getItem('confirmedInterfaceLanguage')).toBe('ru');
    } finally { post.mockRestore(); get.mockRestore(); }
  });
});

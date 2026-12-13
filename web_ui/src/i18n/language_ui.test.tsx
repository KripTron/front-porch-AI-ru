// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later
import { act } from 'react';
import { createRoot } from 'react-dom/client';
import { expect, test, vi } from 'vitest';
import { api } from '../api/client';
import { LanguageSettings } from '../components/LanguageSettings';
import { LanguageProvider, receiveLanguage } from './language';

test('live language changes and saves preserve other form drafts', async () => {
  const english = { interfaceLanguage: 'en', generatedContentLanguage: 'en', speechRecognitionLanguage: 'en' };
  const russian = { ...english, interfaceLanguage: 'ru' };
  const post = vi.spyOn(api, 'post').mockResolvedValue({ languageSettings: { ...russian, speechRecognitionLanguage: 'auto' } });
  const container = document.createElement('div');
  document.body.append(container);
  const root = createRoot(container);
  try {
    receiveLanguage(english);
    await act(async () => root.render(<LanguageProvider><input defaultValue="draft" /><LanguageSettings /></LanguageProvider>));
    const input = container.querySelector('input')!;
    input.value = 'Черновик';
    act(() => receiveLanguage(russian));
    expect(container.textContent).toContain('Язык интерфейса');
    expect(input.value).toBe('Черновик');
    const select = container.querySelectorAll('select')[2];
    await act(async () => { select.value = 'auto'; select.dispatchEvent(new Event('change', { bubbles: true })); });
    expect(post).toHaveBeenCalledWith('/api/settings', { languageSettings: { speechRecognitionLanguage: 'auto' } });
    expect(input.value).toBe('Черновик');
    expect(document.documentElement.lang).toBe('ru');
  } finally {
    act(() => root.unmount());
    container.remove();
    post.mockRestore();
  }
});

test('confirmed English settings are displayed without changing host choices', async () => {
  receiveLanguage({ interfaceLanguage: 'en', generatedContentLanguage: 'ru', speechRecognitionLanguage: 'auto' });
  const container = document.createElement('div');
  document.body.append(container);
  const root = createRoot(container);
  try {
    await act(async () => root.render(<LanguageProvider><LanguageSettings /></LanguageProvider>));
    expect(container.querySelectorAll('select')[1].value).toBe('ru');
    expect(container.querySelectorAll('select')[2].value).toBe('auto');
    expect(document.documentElement.lang).toBe('en');
  } finally { act(() => root.unmount()); container.remove(); }
});

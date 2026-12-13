// Copyright (C) 2026 Front Porch AI
// SPDX-License-Identifier: AGPL-3.0-or-later

import { test, expect, openRoute } from './support/fixtures';
import { join } from 'node:path';

test('language choices synchronize between two open clients without losing a draft', async ({ page }) => {
  const read = async () => (await (await page.request.get('/api/settings')).json()) as {
    languageSettings: { interfaceLanguage: string; generatedContentLanguage: string; speechRecognitionLanguage: string };
  };
  const original = (await read()).languageSettings;
  const other = await page.context().newPage();
  try {
    const viewport = { width: test.info().project.name === 'phone-webkit' ? 400 : 1440, height: 900 };
    await Promise.all([page.setViewportSize(viewport), other.setViewportSize(viewport)]);
    expect((await page.request.post('/api/settings', { data: { languageSettings: { interfaceLanguage: 'en', generatedContentLanguage: 'en', speechRecognitionLanguage: 'en' } } })).ok()).toBe(true);
    await Promise.all([openRoute(page, '/settings'), openRoute(other, '/settings')]);
    const draft = page.getByRole('textbox', { name: 'Additional system instructions', exact: true });
    await draft.fill('Черновик remains unsaved');
    await other.getByRole('combobox', { name: 'Interface language' }).selectOption('ru');
    await expect(page.getByRole('combobox', { name: 'Язык интерфейса' })).toHaveValue('ru');
    await expect(other.getByRole('combobox', { name: 'Язык интерфейса' })).toHaveValue('ru');
    await expect(draft).toHaveValue('Черновик remains unsaved');
    if (process.env.FPAI_REVIEW_ARTIFACT_DIR) {
      await other.screenshot({ path: join(process.env.FPAI_REVIEW_ARTIFACT_DIR, `language-ru-${test.info().project.name}.png`) });
    }
    await page.getByRole('combobox', { name: 'Язык распознавания речи' }).selectOption('auto');
    await expect(other.getByRole('combobox', { name: 'Язык распознавания речи' })).toHaveValue('auto');
    await other.getByRole('combobox', { name: 'Язык генерации' }).selectOption('ru');
    await expect(page.getByRole('combobox', { name: 'Язык генерации' })).toHaveValue('ru');
    await page.getByRole('combobox', { name: 'Язык интерфейса' }).selectOption('en');
    await expect(other.getByRole('combobox', { name: 'Interface language' })).toHaveValue('en');
    expect((await read()).languageSettings).toEqual({ interfaceLanguage: 'en', generatedContentLanguage: 'ru', speechRecognitionLanguage: 'auto' });
    await expect(draft).toHaveValue('Черновик remains unsaved');
  } finally {
    await other.close();
    expect((await page.request.post('/api/settings', { data: { languageSettings: original } })).ok()).toBe(true);
  }
});

test('a stale cached language yields to the signed-in host', async ({ page }) => {
  const response = await page.request.get('/api/settings');
  const original = ((await response.json()) as { languageSettings: Record<string, string> }).languageSettings;
  try {
    expect((await page.request.post('/api/settings', { data: { languageSettings: { interfaceLanguage: 'en' } } })).ok()).toBe(true);
    await page.addInitScript(() => localStorage.setItem('confirmedInterfaceLanguage', 'ru'));
    await openRoute(page, '/settings');
    await expect(page.getByRole('combobox', { name: 'Interface language' })).toHaveValue('en');
    await expect.poll(() => page.evaluate(() => localStorage.getItem('confirmedInterfaceLanguage'))).toBe('en');
    await expect(page.locator('html')).toHaveAttribute('lang', 'en');
  } finally {
    expect((await page.request.post('/api/settings', { data: { languageSettings: original } })).ok()).toBe(true);
  }
});

test('a reconnect refreshes language changes missed while offline', async ({ page, browser }) => {
  const original = ((await (await page.request.get('/api/settings')).json()) as { languageSettings: Record<string, string> }).languageSettings;
  const context = await browser.newContext({ baseURL: process.env.FPAI_BASE_URL, storageState: await page.context().storageState() });
  const offline = await context.newPage();
  await offline.addInitScript(() => {
    const Original = window.WebSocket;
    const sockets: WebSocket[] = [];
    (window as Window & { testSockets?: WebSocket[] }).testSockets = sockets;
    window.WebSocket = class extends Original {
      constructor(url: string | URL, protocols?: string | string[]) {
        super(url, protocols);
        sockets.push(this);
      }
    };
  });
  try {
    expect((await page.request.post('/api/settings', { data: { languageSettings: { interfaceLanguage: 'en' } } })).ok()).toBe(true);
    const socketPromise = offline.waitForEvent('websocket');
    await openRoute(offline, '/settings');
    const socket = await socketPromise;
    await expect(offline.getByRole('combobox', { name: 'Interface language' })).toHaveValue('en');
    const closed = socket.waitForEvent('close');
    await context.setOffline(true);
    await offline.evaluate(() => (window as Window & { testSockets?: WebSocket[] }).testSockets?.forEach((s) => s.close()));
    await closed;
    expect((await page.request.post('/api/settings', { data: { languageSettings: { interfaceLanguage: 'ru' } } })).ok()).toBe(true);
    await context.setOffline(false);
    await expect(offline.getByRole('combobox', { name: 'Язык интерфейса' })).toHaveValue('ru');
  } finally {
    await context.close();
    expect((await page.request.post('/api/settings', { data: { languageSettings: original } })).ok()).toBe(true);
  }
});

test('capture language controls in Midnight light and dark', async ({ page }) => {
  test.skip(process.env.FPAI_SYNTHETIC_REVIEW !== '1' || !process.env.FPAI_REVIEW_ARTIFACT_DIR, 'Requires the synthetic review host and an artifact directory');
  const original = await (await page.request.get('/api/settings')).json() as {
    languageSettings: Record<string, string>; appearance: { themeId: string }; theme: { mode: string };
  };
  try {
    const viewport = { width: test.info().project.name === 'phone-webkit' ? 400 : 1440, height: 900 };
    await page.setViewportSize(viewport);
    expect((await page.request.post('/api/settings', { data: { themeId: 'midnight', darkMode: true, languageSettings: { interfaceLanguage: 'ru' } } })).ok()).toBe(true);
    await openRoute(page, '/settings');
    await expect(page.getByRole('combobox', { name: 'Язык интерфейса' })).toHaveValue('ru');
    for (const mode of ['dark', 'light'] as const) {
      expect((await page.request.post('/api/settings', { data: { darkMode: mode === 'dark' } })).ok()).toBe(true);
      await expect(page.locator('html')).toHaveAttribute('data-theme', mode);
      await page.screenshot({ path: join(process.env.FPAI_REVIEW_ARTIFACT_DIR!, `language-midnight-${mode}-${test.info().project.name}.png`) });
    }
  } finally {
    expect((await page.request.post('/api/settings', { data: { themeId: original.appearance.themeId, darkMode: original.theme.mode === 'dark', languageSettings: original.languageSettings } })).ok()).toBe(true);
  }
});

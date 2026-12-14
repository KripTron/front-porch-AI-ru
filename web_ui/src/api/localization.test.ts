import { afterEach, describe, expect, it, vi } from 'vitest';
import { api, ApiError, parseApiErrorBody } from './client';
import { ChatSocket, type WsEvent } from './ws';
import { matchesMessageCode, metadataOf, parseMessageMetadata } from './localization';

describe('message metadata', () => {
  afterEach(() => vi.unstubAllGlobals());

  it('parses metadata on a successful HTTP refusal and handles old responses', async () => {
    const fetch = vi.fn()
      .mockResolvedValueOnce(new Response(JSON.stringify({ ok: false, message: 'not ready', i18n: { message: { code: 'backend.connection_failed', args: {} } } }), { status: 200 }))
      .mockResolvedValueOnce(new Response(JSON.stringify({ ok: false, message: 'old host' }), { status: 200 }));
    vi.stubGlobal('fetch', fetch);
    const current = await api.get<{ ok: boolean; message: string; i18n: unknown }>('/test');
    const old = await api.get<{ ok: boolean; message: string }>('/test');
    expect(current.message).toBe('not ready');
    expect(metadataOf(current).message.code).toBe('backend.connection_failed');
    expect(old.message).toBe('old host');
    expect(metadataOf(old)).toEqual({});
  });

  it('preserves ordinary text failures from file downloads', async () => {
    vi.stubGlobal('fetch', vi.fn().mockResolvedValue(new Response('download failed', { status: 503 })));
    try {
      await api.getForBlob('/test');
      throw new Error('expected failure');
    } catch (error) {
      expect(error).toBeInstanceOf(ApiError);
      expect((error as ApiError).message).toBe('download failed');
      expect((error as ApiError).status).toBe(503);
    }
  });

  it('normalizes websocket metadata while retaining the original status', () => {
    class Socket {
      static latest: Socket;
      onopen: (() => void) | null = null;
      onmessage: ((event: { data: string }) => void) | null = null;
      onclose: (() => void) | null = null;
      onerror: (() => void) | null = null;
      constructor() { Socket.latest = this; }
      close() {}
    }
    vi.stubGlobal('WebSocket', Socket);
    const events: WsEvent[] = [];
    new ChatSocket((event) => events.push(event)).connect();
    Socket.latest.onmessage?.({ data: JSON.stringify({ event: 'story_status', status: 'working', i18n: { status: { code: 'story.distilling_chunk', args: { chunk: 1, totalChunks: 3, totalMessages: 55 } } } }) });
    Socket.latest.onmessage?.({ data: JSON.stringify({ event: 'story_status', status: 'old host' }) });
    expect(events[0].status).toBe('working');
    expect(events[0].i18n?.status.args.chunk).toBe(1);
    expect(events[1].status).toBe('old host');
    expect(events[1].i18n).toBeUndefined();
  });
  it('preserves the fallback and parses typed arguments', () => {
    const error = parseApiErrorBody(JSON.stringify({ error: 'wait', retryAfter: 3,
      i18n: { error: { code: 'auth.rate_limited', args: { retryAfterSeconds: 3 } } } }), 429);
    expect(error.message).toBe('wait');
    expect(error.payload.retryAfter).toBe(3);
    expect(error.i18n.error).toEqual({ code: 'auth.rate_limited', args: { retryAfterSeconds: 3 } });
  });

  it('rejects malformed values without losing fallback text', () => {
    const error = parseApiErrorBody('{"error":"old","i18n":{"error":{"code":"auth.bad","args":{"x":null}}}}', 400);
    expect(error.message).toBe('old');
    expect(error.i18n.error).toBeUndefined();
    expect(parseApiErrorBody('download failed', 500).message).toBe('download failed');
    expect(parseMessageMetadata({ error: { code: 'bad', args: {} } }).error).toBeUndefined();
    expect(parseMessageMetadata({ error: { code: 'auth.rate_limited', args: { retryAfterSeconds: '3' } } }).error).toBeUndefined();
  });

  it('handles old conflicts and prefers a valid new code', () => {
    expect(matchesMessageCode({}, 'error', 'import.persona_pick', true)).toBe(true);
    const metadata = metadataOf({ i18n: { error: { code: 'import.name_collision', args: {} } } });
    expect(matchesMessageCode(metadata, 'error', 'import.persona_pick', true)).toBe(false);
    expect(matchesMessageCode(metadata, 'error', 'import.name_collision', false)).toBe(true);
    const unknown = metadataOf({ i18n: { error: { code: 'future.conflict', args: {} } } });
    expect(matchesMessageCode(unknown, 'error', 'import.persona_pick', true)).toBe(true);
  });

  it('keeps numeric and boolean world progress parameters', () => {
    const metadata = parseMessageMetadata({ data: { code: 'world_wiki.catalog_found', args: { pages: 24, ranked: true } } });
    expect(metadata.data.args).toEqual({ pages: 24, ranked: true });
    expect(parseMessageMetadata({ data: { code: 'world_wiki.catalog_found', args: { pages: '24', ranked: true } } }).data).toBeUndefined();
  });
});

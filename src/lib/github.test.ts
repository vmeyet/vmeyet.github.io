import assert from 'node:assert/strict';
import { afterEach, beforeEach, describe, it, type Mock, mock } from 'node:test';
import { fetchRepoStats } from './github.ts';

const repoResponse = {
  pushed_at: '2026-12-09T16:19:04Z',
  stargazers_count: 2,
  language: 'Rust',
  license: { spdx_id: 'MIT' },
};

function release(tag: string, draft = false) {
  return {
    tag_name: tag,
    published_at: '2026-12-04T13:36:10Z',
    html_url: `https://github.com/vmeyet/revu-tui/releases/tag/${tag}`,
    body: `## Release Notes\n\n- Notes for ${tag}.`,
    draft,
  };
}

function serve(routes: Record<string, unknown>) {
  return mock.method(globalThis, 'fetch', async (input: string | URL) => {
    const path = String(input).replace('https://api.github.com', '');
    return path in routes ? Response.json(routes[path]) : new Response('', { status: 500 });
  });
}

describe('fetchRepoStats', () => {
  let warn: Mock<typeof console.warn>;

  beforeEach(() => {
    warn = mock.method(console, 'warn', () => {});
  });

  afterEach(() => {
    mock.restoreAll();
  });

  it('maps the repo details and the five latest published releases', async () => {
    serve({
      '/repos/vmeyet/revu-tui': repoResponse,
      '/repos/vmeyet/revu-tui/releases?per_page=10': [
        release('v0.5.0', true),
        release('v0.4.0'),
        release('v0.3.0'),
        release('v0.2.0'),
        release('v0.1.0'),
        release('v0.0.2'),
        release('v0.0.1'),
      ],
    });

    const stats = await fetchRepoStats('vmeyet/revu-tui');

    assert.equal(stats.url, 'https://github.com/vmeyet/revu-tui');
    assert.deepEqual(stats.pushedAt, new Date('2026-12-09T16:19:04Z'));
    assert.equal(stats.stars, 2);
    assert.equal(stats.language, 'Rust');
    assert.equal(stats.license, 'MIT');
    assert.deepEqual(
      stats.releases.map((item) => item.tag),
      ['v0.4.0', 'v0.3.0', 'v0.2.0', 'v0.1.0', 'v0.0.2'],
    );
    assert.equal(stats.releases[0]?.summary, 'Notes for v0.4.0');
  });

  it('orders releases by publish date, newest first', async () => {
    serve({
      '/repos/vmeyet/netpulse': repoResponse,
      '/repos/vmeyet/netpulse/releases?per_page=10': [
        { ...release('v0.1.1'), published_at: '2026-12-10T16:05:25Z' },
        { ...release('v0.1.2'), published_at: '2026-12-11T13:35:29Z' },
        { ...release('v0.1.0'), published_at: '2026-11-23T16:58:43Z' },
      ],
    });

    const stats = await fetchRepoStats('vmeyet/netpulse');

    assert.deepEqual(
      stats.releases.map((item) => item.tag),
      ['v0.1.2', 'v0.1.1', 'v0.1.0'],
    );
  });

  it('falls back to the latest tag dated by its commit when there is no release', async () => {
    serve({
      '/repos/vmeyet/vtui': repoResponse,
      '/repos/vmeyet/vtui/releases?per_page=10': [],
      '/repos/vmeyet/vtui/tags?per_page=1': [{ name: 'v0.9.0', commit: { sha: 'abc123' } }],
      '/repos/vmeyet/vtui/commits/abc123': { commit: { committer: { date: '2026-11-18T12:17:43Z' } } },
    });

    const stats = await fetchRepoStats('vmeyet/vtui');

    assert.deepEqual(stats.releases, [
      {
        tag: 'v0.9.0',
        date: new Date('2026-11-18T12:17:43Z'),
        url: 'https://github.com/vmeyet/vtui/tree/v0.9.0',
      },
    ]);
  });

  it('leaves out language and license when GitHub has none', async () => {
    serve({
      '/repos/vmeyet/vtui': { ...repoResponse, language: null, license: null },
      '/repos/vmeyet/vtui/releases?per_page=10': [release('v0.1.0')],
    });

    const stats = await fetchRepoStats('vmeyet/vtui');

    assert.equal('language' in stats, false);
    assert.equal('license' in stats, false);
  });

  it('omits the stats of a failed call and warns instead of throwing', async () => {
    serve({ '/repos/vmeyet/revu-tui/releases?per_page=10': [release('v0.1.0')] });

    const stats = await fetchRepoStats('vmeyet/revu-tui');

    assert.deepEqual(Object.keys(stats).toSorted(), ['releases', 'url']);
    assert.equal(stats.releases.length, 1);
    assert.equal(warn.mock.callCount(), 1);
  });

  it('returns no release when every call fails', async () => {
    serve({});

    const stats = await fetchRepoStats('vmeyet/revu-tui');

    assert.deepEqual(stats.releases, []);
  });

  it('sends the token as a bearer when one is given', async () => {
    const fetch = serve({});

    await fetchRepoStats('vmeyet/revu-tui', 'secret');

    const headers = new Headers(fetch.mock.calls[0]?.arguments[1]?.headers);
    assert.equal(headers.get('Authorization'), 'Bearer secret');
  });
});

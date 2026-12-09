import assert from 'node:assert/strict';
import { describe, it } from 'node:test';
import { summarizeNotes } from './releaseNotes.ts';

describe('summarizeNotes', () => {
  const cases = [
    {
      behaviour: 'takes the first bullet under the headings and drops its Markdown marks',
      notes:
        '## Release Notes\n\n### New\n\n- **`K` has the agent review an MR first.**\n  In the queue and in an MR.\n- **Second.**',
      summary: 'K has the agent review an MR first',
    },
    {
      behaviour: 'keeps the first sentence of a paragraph',
      notes: 'First release: diagrams drawn as text. Agrees with mermaid 12.3.0 on parsing.\n\nInstall: x',
      summary: 'First release: diagrams drawn as text',
    },
    {
      behaviour: 'does not cut a sentence at a version number',
      notes: '- Mermaid as text is drawn by vt-mermaid 0.3: edges keep to their sides.',
      summary: 'Mermaid as text is drawn by vt-mermaid 0.3: edges keep to their sides',
    },
    {
      behaviour: 'drops the commit type and the pull request credit of generated notes',
      notes:
        "## What's Changed\n* feat: package NetPulse as a DMG by @vmeyet in https://github.com/vmeyet/netpulse/pull/1",
      summary: 'Package NetPulse as a DMG',
    },
    {
      behaviour: 'keeps the text of a link and drops its URL',
      notes: '- See the [new guide](https://example.com/guide) for agents.',
      summary: 'See the new guide for agents',
    },
    {
      behaviour: 'skips an HTML comment before the notes',
      notes: '<!-- generated -->\n\nFaster start.',
      summary: 'Faster start',
    },
  ];

  for (const { behaviour, notes, summary } of cases) {
    it(behaviour, () => {
      assert.equal(summarizeNotes(notes), summary);
    });
  }

  it('returns nothing when the notes only tell how to install the release', () => {
    const notes =
      '## Install slack 0.3.0\n\n### Install prebuilt binaries via Homebrew\n\n```sh\nbrew install slack\n```';

    assert.equal(summarizeNotes(notes), undefined);
  });

  it('stops at the install section that follows the notes', () => {
    assert.equal(summarizeNotes('- Faster start.\n\n## Install mrk 0.12.0\n\nRun brew.'), 'Faster start');
  });

  it('returns nothing for empty notes or notes made of headings only', () => {
    assert.equal(summarizeNotes(''), undefined);
    assert.equal(summarizeNotes('## Release Notes\n\n### New\n'), undefined);
  });
});

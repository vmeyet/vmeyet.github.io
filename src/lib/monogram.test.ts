import assert from 'node:assert/strict';
import { describe, it } from 'node:test';
import { monogram } from './monogram.ts';

describe('monogram', () => {
  const cases = [
    { name: 'revu', expected: 're', behaviour: 'takes the first two letters of a single word' },
    { name: 'vt-mermaid', expected: 'vm', behaviour: 'takes the initial of each word of a hyphenated name' },
    { name: 'NetPulse', expected: 'ne', behaviour: 'lowers the case' },
    { name: 'a-b-c-d', expected: 'ab', behaviour: 'stops at two letters' },
    { name: 'x', expected: 'x', behaviour: 'keeps a one-letter name as it is' },
    { name: '', expected: '', behaviour: 'returns nothing for an empty name' },
  ];

  for (const { name, expected, behaviour } of cases) {
    it(behaviour, () => {
      assert.equal(monogram(name), expected);
    });
  }
});

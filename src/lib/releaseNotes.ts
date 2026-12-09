const HEADING = /^#/;
const INSTALL_HEADING = /^#+\s+(?:Install|Download)\b/m;
const HTML_COMMENT = /^<!--/;
const LIST_MARKER = /^[-*+]\s+/;
const COMMIT_TYPE = /^[a-z]+(\([^)]*\))?!?:\s+/;
const PULL_REQUEST_CREDIT = /\s+by @\S+ in \S+$/;
const LINK = /\[([^\]]+)\]\([^)]*\)/g;
const EMPHASIS = /\*\*|__|`/g;
const FIRST_SENTENCE = /^(.+?[.!?])\s+(?=[A-Z])/;

export function summarizeNotes(notes: string): string | undefined {
  const [changes = ''] = notes.split(INSTALL_HEADING);
  const firstLine = changes
    .split('\n')
    .map((line) => line.trim())
    .find(isProse);
  if (!firstLine) return undefined;
  const text = toPlainText(firstLine);
  return text === '' ? undefined : capitalize(firstSentence(text));
}

function isProse(line: string): boolean {
  return line !== '' && !HEADING.test(line) && !HTML_COMMENT.test(line);
}

function toPlainText(line: string): string {
  return line
    .replace(LIST_MARKER, '')
    .replace(PULL_REQUEST_CREDIT, '')
    .replace(COMMIT_TYPE, '')
    .replace(LINK, '$1')
    .replace(EMPHASIS, '')
    .trim();
}

function firstSentence(text: string): string {
  const sentence = FIRST_SENTENCE.exec(text)?.[1] ?? text;
  return sentence.replace(/\.$/, '');
}

function capitalize(text: string): string {
  return text.charAt(0).toUpperCase() + text.slice(1);
}

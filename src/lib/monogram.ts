const MONOGRAM_LENGTH = 2;

export function monogram(name: string): string {
  const words = name.split(/[^\p{L}\p{N}]+/u).filter((word) => word !== '');
  const initials = words.map((word) => word.charAt(0)).join('');
  const letters = words.length > 1 ? initials : (words[0] ?? '');
  return letters.slice(0, MONOGRAM_LENGTH).toLowerCase();
}

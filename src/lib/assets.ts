const images = import.meta.glob<ImageMetadata>('../content/projects/*/*.{png,svg}', {
  eager: true,
  import: 'default',
});

const recordings = import.meta.glob<string>('../content/projects/*/*.mp4', {
  eager: true,
  query: '?url',
  import: 'default',
});

export function findImage(slug: string, file: string): ImageMetadata | undefined {
  return images[`../content/projects/${slug}/${file}`];
}

export function requireImage(slug: string, file: string): ImageMetadata {
  const image = findImage(slug, file);
  if (!image) throw new Error(`${slug}: ${file} is missing from the project folder`);
  return image;
}

export function findRecording(slug: string, file: string): string | undefined {
  return recordings[`../content/projects/${slug}/${file}`];
}

export function requireRecording(slug: string, file: string): string {
  const recording = findRecording(slug, file);
  if (!recording) throw new Error(`${slug}: ${file} is missing from the project folder`);
  return recording;
}

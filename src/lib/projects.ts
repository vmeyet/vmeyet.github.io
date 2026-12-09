import { type CollectionEntry, getCollection } from 'astro:content';
import { GITHUB_TOKEN } from 'astro:env/server';
import { findImage, findRecording } from './assets';
import { fetchRepoStats, type RepoStats } from './github';

type Entry = CollectionEntry<'projects'>;

export type Media = {
  poster: ImageMetadata;
  alt: string;
  isPortrait: boolean;
  recording?: string;
};

export type Project = {
  entry: Entry;
  stats: RepoStats;
  icon?: ImageMetadata;
  media?: Media;
};

async function loadProjects(): Promise<readonly Project[]> {
  const entries = await getCollection('projects');
  const sorted = entries.toSorted((a, b) => a.data.order - b.data.order);
  return Promise.all(sorted.map(loadProject));
}

async function loadProject(entry: Entry): Promise<Project> {
  const icon = findImage(entry.id, 'icon.svg') ?? findImage(entry.id, 'icon.png');
  const media = findMedia(entry);
  const stats = await fetchRepoStats(entry.data.repo, GITHUB_TOKEN);
  const language = entry.data.language ?? stats.language;
  return {
    entry,
    stats: { ...stats, ...(language && { language }) },
    ...(icon && { icon }),
    ...(media && { media }),
  };
}

function findMedia(entry: Entry): Media | undefined {
  const poster = findImage(entry.id, 'poster.png');
  if (!poster) return undefined;
  const alt = entry.data.mediaAlt;
  if (!alt) throw new Error(`${entry.id}: poster.png needs a mediaAlt in index.md`);
  const recording = findRecording(entry.id);
  return { poster, alt, isPortrait: poster.height > poster.width, ...(recording && { recording }) };
}

export const projects = await loadProjects();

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
  pluginMedia?: Media;
};

type MediaFiles = {
  poster: string;
  recording: string;
};

const DEMO_FILES: MediaFiles = { poster: 'poster.png', recording: 'demo.mp4' };
const PLUGIN_FILES: MediaFiles = { poster: 'plugin.png', recording: 'plugin.mp4' };

async function loadProjects(): Promise<readonly Project[]> {
  const entries = await getCollection('projects');
  const sorted = entries.toSorted((a, b) => a.data.order - b.data.order);
  return Promise.all(sorted.map(loadProject));
}

async function loadProject(entry: Entry): Promise<Project> {
  const icon = findImage(entry.id, 'icon.svg') ?? findImage(entry.id, 'icon.png');
  const media = findMedia(entry.id, DEMO_FILES, entry.data.mediaAlt);
  const pluginMedia = findMedia(entry.id, PLUGIN_FILES, entry.data.plugin?.mediaAlt);
  const stats = await fetchRepoStats(entry.data.repo, GITHUB_TOKEN);
  const language = entry.data.language ?? stats.language;
  return {
    entry,
    stats: { ...stats, ...(language && { language }) },
    ...(icon && { icon }),
    ...(media && { media }),
    ...(pluginMedia && { pluginMedia }),
  };
}

function findMedia(slug: string, files: MediaFiles, alt: string | undefined): Media | undefined {
  const poster = findImage(slug, files.poster);
  if (!poster) return undefined;
  if (!alt) throw new Error(`${slug}: ${files.poster} needs its mediaAlt in index.md`);
  const recording = findRecording(slug, files.recording);
  return { poster, alt, isPortrait: poster.height > poster.width, ...(recording && { recording }) };
}

export const projects = await loadProjects();

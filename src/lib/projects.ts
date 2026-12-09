import { type CollectionEntry, getCollection } from 'astro:content';
import { GITHUB_TOKEN } from 'astro:env/server';
import { fetchRepoStats, type RepoStats } from './github';

export type Project = {
  entry: CollectionEntry<'projects'>;
  stats: RepoStats;
};

async function loadProjects(): Promise<readonly Project[]> {
  const entries = await getCollection('projects');
  const sorted = entries.toSorted((a, b) => a.data.order - b.data.order);
  return Promise.all(
    sorted.map(async (entry) => ({ entry, stats: await fetchRepoStats(entry.data.repo, GITHUB_TOKEN) })),
  );
}

export const projects = await loadProjects();

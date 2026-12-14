import { z } from 'astro/zod';
import { summarizeNotes } from './releaseNotes.ts';

export type Release = {
  tag: string;
  date: Date;
  url: string;
  summary?: string;
};

export type RepoStats = {
  url: string;
  pushedAt?: Date;
  stars?: number;
  language?: string;
  license?: string;
  releases: readonly Release[];
};

const RECENT_RELEASES = 5;

const repoSchema = z.object({
  pushed_at: z.coerce.date(),
  stargazers_count: z.number(),
  language: z.string().nullable(),
  license: z.object({ spdx_id: z.string() }).nullable(),
});

const releaseSchema = z.object({
  tag_name: z.string(),
  published_at: z.coerce.date(),
  html_url: z.string(),
  body: z.string().nullable(),
  draft: z.boolean(),
});

const tagsSchema = z.array(z.object({ name: z.string(), commit: z.object({ sha: z.string() }) }));

const commitSchema = z.object({
  commit: z.object({ committer: z.object({ date: z.coerce.date() }) }),
});

type GetJson = <T>(path: string, schema: z.ZodType<T>) => Promise<T | undefined>;

export async function fetchRepoStats(repo: string, token?: string): Promise<RepoStats> {
  const getJson = createClient(token);
  const [details, releases] = await Promise.all([fetchDetails(getJson, repo), fetchReleases(getJson, repo)]);
  return { url: `https://github.com/${repo}`, ...details, releases };
}

async function fetchDetails(getJson: GetJson, repo: string): Promise<Omit<RepoStats, 'url' | 'releases'>> {
  const details = await getJson(`/repos/${repo}`, repoSchema);
  if (!details) return {};
  return {
    pushedAt: details.pushed_at,
    stars: details.stargazers_count,
    ...(details.language && { language: details.language }),
    ...(details.license && { license: details.license.spdx_id }),
  };
}

async function fetchReleases(getJson: GetJson, repo: string): Promise<readonly Release[]> {
  const releases = await getJson(`/repos/${repo}/releases?per_page=10`, z.array(releaseSchema));
  const recent = (releases ?? [])
    .filter((release) => !release.draft)
    .toSorted((a, b) => b.published_at.getTime() - a.published_at.getTime())
    .slice(0, RECENT_RELEASES)
    .map(toRelease);
  if (recent.length > 0) return recent;
  const tag = await fetchLatestTag(getJson, repo);
  return tag ? [tag] : [];
}

function toRelease(release: z.infer<typeof releaseSchema>): Release {
  const summary = summarizeNotes(release.body ?? '');
  return {
    tag: release.tag_name,
    date: release.published_at,
    url: release.html_url,
    ...(summary && { summary }),
  };
}

async function fetchLatestTag(getJson: GetJson, repo: string): Promise<Release | undefined> {
  const [tag] = (await getJson(`/repos/${repo}/tags?per_page=1`, tagsSchema)) ?? [];
  if (!tag) return undefined;
  const commit = await getJson(`/repos/${repo}/commits/${tag.commit.sha}`, commitSchema);
  if (!commit) return undefined;
  return {
    tag: tag.name,
    date: commit.commit.committer.date,
    url: `https://github.com/${repo}/tree/${tag.name}`,
  };
}

function createClient(token: string | undefined): GetJson {
  const headers = {
    Accept: 'application/vnd.github+json',
    'X-GitHub-Api-Version': '2022-11-28',
    ...(token && { Authorization: `Bearer ${token}` }),
  };
  return async (path, schema) => {
    try {
      const response = await fetch(`https://api.github.com${path}`, { headers });
      if (!response.ok) throw new Error(`HTTP ${response.status}`);
      return schema.parse(await response.json());
    } catch (error) {
      console.warn(`[github] skipped ${path}: ${error instanceof Error ? error.message : String(error)}`);
      return undefined;
    }
  };
}

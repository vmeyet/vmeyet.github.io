import { defineCollection } from 'astro:content';
import { glob } from 'astro/loaders';
import { z } from 'astro/zod';

const projects = defineCollection({
  loader: glob({ pattern: '*.md', base: './src/content/projects' }),
  schema: z.object({
    name: z.string(),
    repo: z.string().regex(/^[\w.-]+\/[\w.-]+$/, 'repo must be owner/name'),
    tagline: z.string(),
    accent: z.string().regex(/^#[0-9a-fA-F]{6}$/, 'accent must be a #rrggbb colour'),
    install: z.string().optional(),
    features: z.array(z.string()),
    order: z.number().int(),
  }),
});

export const collections = { projects };

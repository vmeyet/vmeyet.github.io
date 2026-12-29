import { defineCollection } from 'astro:content';
import { glob } from 'astro/loaders';
import { z } from 'astro/zod';

const feature = z.object({
  title: z.string(),
  text: z.string().optional(),
  keys: z.array(z.string()).optional(),
});

const clip = z.object({ file: z.string(), alt: z.string() });

const step = feature.extend({ code: z.string().optional() });

const projects = defineCollection({
  loader: glob({ pattern: '*/index.md', base: './src/content/projects' }),
  schema: z.object({
    name: z.string(),
    repo: z.string().regex(/^[\w.-]+\/[\w.-]+$/, 'repo must be owner/name'),
    tagline: z.string(),
    problem: z.string(),
    install: z.string().optional(),
    language: z.string().optional(),
    mediaAlt: z.string().optional(),
    features: z.array(feature.extend({ clip: clip.optional() })),
    steps: z.object({ title: z.string().default('Flow'), items: z.array(step) }).optional(),
    example: z
      .object({
        source: z.object({
          label: z.string(),
          lang: z.enum(['markdown', 'mermaid', 'rust']),
          code: z.string(),
        }),
        result: z.union([
          z.object({ label: z.string(), text: z.string() }),
          z.object({ label: z.string(), image: z.string(), alt: z.string() }),
        ]),
      })
      .optional(),
    plugin: z
      .object({
        summary: z.string(),
        install: z.array(z.string()),
        mediaAlt: z.string().optional(),
        features: z.array(feature),
      })
      .optional(),
    order: z.number().int(),
  }),
});

export const collections = { projects };

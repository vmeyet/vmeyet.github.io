import { createMarkdownProcessor } from '@astrojs/markdown-remark';

const processor = await createMarkdownProcessor({ syntaxHighlight: false });

export async function renderMarkdown(markdown: string): Promise<string> {
  const { code } = await processor.render(markdown);
  return code;
}

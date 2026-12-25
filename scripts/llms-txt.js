'use strict';

hexo.extend.generator.register('llms_txt', locals => {
  const base = hexo.config.url.replace(/\/$/, '');
  const pageUrl = p => base + '/' + String(p.path).replace(/index\.html$/, '');
  const posts = locals.posts.sort('-date');

  const lines = [
    "# Ceshihao's Blog",
    '',
    '> Personal blog of Zheng Dayu (GitHub: ceshihao), Staff Engineer at Alibaba Cloud. Topics: Kubernetes, cloud native, Go, Java/JVM, Python, MySQL, distributed tracing and LLM infrastructure.',
    '',
    '## Pages',
    '',
    `- [About / Resume (Chinese)](${base}/about/): work history, education and open-source contributions`,
    `- [About / Resume (English)](${base}/en/about/): work history, education and open-source contributions`,
    '',
    '## Posts',
    ''
  ];

  posts.each(post => {
    const desc = post.description ? `: ${post.description}` : '';
    lines.push(`- [${post.title}](${pageUrl(post)})${desc}`);
  });

  return { path: 'llms.txt', data: lines.join('\n') + '\n' };
});
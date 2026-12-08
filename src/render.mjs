import { posix } from 'node:path';
import { compareNames, encodeNotePath } from '../scripts/note-paths.mjs';
import { documentUrl } from '../scripts/pedia.mjs';

export function escapeHtml(value = '') {
  return String(value).replace(/[&<>"']/g, char => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[char]);
}

const e = escapeHtml;
// HTML comes from the same Typst compilation as the body; raw names remain IDs.
const displayTitle = entry => entry.titleHtml ?? e(entry.title);
const plainTitle = entry => entry.titleText ?? entry.title;
const arrow = '<svg viewBox="0 0 24 24" fill="none" aria-hidden="true"><path d="M4 12h15M13 5l7 7-7 7" stroke="currentColor" stroke-width="1.2"/></svg>';
const searchIcon = '<svg viewBox="0 0 24 24" fill="none" aria-hidden="true"><circle cx="10.5" cy="10.5" r="6.5" stroke="currentColor" stroke-width="1.4"/><path d="m16 16 5 5" stroke="currentColor" stroke-width="1.4"/></svg>';
const folderIcon = '<svg viewBox="0 0 24 24" fill="none" aria-hidden="true"><path d="M3 7V5.5A1.5 1.5 0 0 1 4.5 4H9l2 3h8.5A1.5 1.5 0 0 1 21 8.5v10a1.5 1.5 0 0 1-1.5 1.5h-15A1.5 1.5 0 0 1 3 18.5V7Z" stroke="currentColor" stroke-width="1.2"/><path d="M3 8h18" stroke="currentColor" stroke-width="1.2"/></svg>';
const chevron = '<svg class="directory-chevron" viewBox="0 0 16 16" fill="none" aria-hidden="true"><path d="m6 3 5 5-5 5" stroke="currentColor" stroke-width="1.2"/></svg>';
const href = (site, path = '') => `${site.base}${path}`;
const hasCollection = (site, name) => !site.collections || site.collections.includes(name);

function header(site, section) {
  return `<header class="site-header"><div class="header-inner">
    <a class="wordmark" href="${href(site)}" aria-label="${e(site.title)} 主页">${e(site.title)}</a>
    <nav aria-label="主导航">
      <a href="${href(site)}" ${section === 'home' ? 'aria-current="page"' : ''}>主页</a>
      ${hasCollection(site, 'notes') ? `<a href="${href(site, 'notes/')}" ${section === 'notes' ? 'aria-current="page"' : ''}>笔记</a>` : ''}
      ${hasCollection(site, 'pedia') ? `<a href="${href(site, 'pedia/')}" ${section === 'pedia' ? 'aria-current="page"' : ''}>百科</a>` : ''}
      <a href="${href(site, 'graph/')}" ${section === 'graph' ? 'aria-current="page"' : ''}>关系图</a>
    </nav>
  </div></header>`;
}

function footer(site) {
  return `<footer class="site-footer"><span>© ${new Date().getFullYear()} ${e(site.author)}</span><a href="#top" class="back-top">回到顶部 ↑</a></footer>`;
}

function layout(site, { title, body, note = false, section = note ? 'notes' : 'home', path = '', dev = false, script }) {
  const canonical = site.url ? `<link rel="canonical" href="${e(new URL(href(site, path), site.url))}">` : '';
  return `<!doctype html>
<html lang="zh-CN"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>${e(title ? `${title} - ${site.title}` : `${site.title} - 个人主页`)}</title>
<meta name="description" content="${e(site.description)}"><meta name="theme-color" content="#ffffff">
<meta property="og:title" content="${e(title || site.title)}"><meta property="og:description" content="${e(site.description)}"><meta property="og:type" content="${note ? 'article' : 'website'}">
${canonical}<link rel="icon" type="image/svg+xml" href="${e(href(site, site.favicon || 'favicon.svg'))}">
<link rel="preload" href="${href(site, 'fonts/serif.woff2')}" as="font" type="font/woff2" crossorigin>
<link rel="stylesheet" href="${href(site, 'typst.css')}"><link rel="stylesheet" href="${href(site, 'style.css')}"><script src="${href(site, 'client.js')}" defer></script>
${script ? `<script src="${href(site, script)}" defer></script>` : ''}
</head><body id="top" class="${note ? 'reading-page' : 'home-page'}"><a class="skip-link" href="#main">跳转到正文</a>
${header(site, section)}${body}${footer(site)}${dev ? `<script src="${href(site, '__dev/client.js')}" defer></script>` : ''}</body></html>`;
}

function fileTree(site, notes, { flat = false } = {}) {
  const root = { directories: new Map(), files: [] };
  for (const note of notes) {
    const parts = flat ? [] : note.slug.split('/');
    parts.pop();
    let current = root;
    let path = '';
    for (const part of parts) {
      path = path ? `${path}/${part}` : part;
      if (!current.directories.has(part)) current.directories.set(part, { name: part, path, directories: new Map(), files: [] });
      current = current.directories.get(part);
    }
    current.files.push(note);
  }
  const renderFile = note => `<li class="file-node" data-file="${e(`${note.slug}.typ`)}" data-search="${e(`${note.title} ${plainTitle(note)} ${note.slug}.typ ${note.text || ''}`.normalize('NFKC').toLocaleLowerCase())}"><a class="file-link" href="${e(documentUrl(site, note))}"><span class="file-name">${displayTitle(note)}</span><span class="file-arrow">${arrow}</span></a></li>`;
  const render = directory => `<ul class="file-tree">${[...directory.directories.values()].sort((a, b) => compareNames(a.name, b.name)).map(child => `<li class="directory-node"><details data-directory="${e(child.path)}"><summary>${chevron}<span class="directory-name">${e(child.name)}</span></summary>${render(child)}</details></li>`).join('')}${directory.files.sort((a, b) => compareNames(a.title, b.title)).map(renderFile).join('')}</ul>`;
  return render(root);
}

function directoryBrowser(site, entries, { encyclopedia = false } = {}) {
  const unit = encyclopedia ? '词条' : '笔记';
  const singular = unit;
  const name = encyclopedia ? '百科' : '笔记';
  return `<div class="directory-browser" data-file-unit="${unit}" data-file-singular="${singular}"><div class="directory-toolbar"><h2>全部${unit}</h2>
    <label class="search-field" data-directory-search hidden>${searchIcon}<input type="search" id="note-search" placeholder="搜索${unit}..." aria-label="搜索${unit}" autocomplete="off"><kbd>/</kbd></label></div>
    <p id="search-status" class="sr-only" role="status" aria-live="polite"></p><nav aria-label="${name}目录">${fileTree(site, entries, { flat: encyclopedia })}</nav>
    ${entries.length ? `<div class="empty-state" hidden><h3>没有找到${unit}</h3><p>请尝试其他关键词, 或清空搜索内容.</p><button id="clear-search">显示全部${unit} ${arrow}</button></div>` : `<div class="directory-empty">暂时没有${unit}.</div>`}
    <div class="directory-footer"><span data-file-count>${entries.length}${unit}</span><div class="directory-actions" hidden><button data-expand-all>全部展开</button><span aria-hidden="true">/</span><button data-collapse-all>全部折叠</button></div></div>
  </div>`;
}

export function homePage(site, dev) {
  const profile = site.profile || {};
  return layout(site, { dev, body: `<main id="main" class="profile content-width">
    <header class="profile-intro">
      <p class="eyebrow">个人主页</p>
      <h1>${e(profile.name || site.author)}</h1>
      ${profile.role ? `<p class="profile-role">${e(profile.role)}</p>` : ''}
    </header>
    ${profile.about?.length ? `<section class="profile-section" aria-labelledby="about-title"><h2 id="about-title">关于</h2><div class="profile-prose">${profile.about.map(paragraph => `<p>${e(paragraph)}</p>`).join('')}</div></section>` : ''}
    ${profile.interests?.length ? `<section class="profile-section" aria-labelledby="interests-title"><h2 id="interests-title">兴趣</h2><ul class="profile-interests">${profile.interests.map(interest => `<li>${e(interest)}</li>`).join('')}</ul></section>` : ''}
    <section class="profile-section" aria-labelledby="explore-title"><h2 id="explore-title">浏览</h2><div class="profile-explore">
      ${hasCollection(site, 'notes') ? `<a href="${href(site, 'notes/')}"><h3>笔记</h3>${arrow}</a>` : ''}
      ${hasCollection(site, 'pedia') ? `<a href="${href(site, 'pedia/')}"><h3>百科</h3>${arrow}</a>` : ''}
      <a href="${href(site, 'graph/')}"><h3>关系图</h3>${arrow}</a>
    </div></section>
    ${profile.links?.length ? `<section class="profile-section" aria-labelledby="links-title"><h2 id="links-title">其他</h2><ul class="profile-links">${profile.links.map(link => `<li><a href="${e(link.url)}">${e(link.label)} <span aria-hidden="true">↗</span></a></li>`).join('')}</ul></section>` : ''}
  </main>` });
}

export function notesPage(site, notes, dev) {
  return layout(site, { title: '笔记', section: 'notes', path: 'notes/', dev, body: `
    <main id="main" class="collection content-width">
      <header class="collection-heading"><h1>笔记</h1></header>
      ${directoryBrowser(site, notes)}
    </main>` });
}

export function notePage(site, note, notes, dev, adjacency) {
  const isObject = note.collection === 'pedia';
  const folder = posix.dirname(note.slug);
  if (!adjacency) {
    const siblings = notes.filter(other => isObject || posix.dirname(other.slug) === folder)
      .sort((a, b) => compareNames(a.title, b.title));
    const index = siblings.indexOf(note);
    adjacency = { previous: siblings[index - 1], next: siblings[index + 1] };
  }
  const { previous, next } = adjacency;
  const returnUrl = isObject ? href(site, 'pedia/') : href(site, 'notes/');
  const returnTitle = isObject ? '百科' : '笔记';
  const path = isObject ? `pedia/${encodeURIComponent(note.title)}/` : `notes/${encodeNotePath(note.slug)}/`;
  const sourcePath = `${isObject ? 'pedia' : 'notes'}/${encodeNotePath(note.slug)}.typ`;
  const references = [
    { title: '引用', direction: 'outgoing', notes: note.outgoing },
    { title: '被引用', direction: 'incoming', notes: note.incoming },
  ].filter(group => group.notes.length);
  return layout(site, { title: plainTitle(note), note: true, section: isObject ? 'pedia' : 'notes', dev, path, body: `
  <div class="reading-progress" aria-hidden="true"><span></span></div><main id="main" class="reading-main content-width">
    <div class="breadcrumb"><a href="${returnUrl}">${returnTitle}</a><span>/</span><span>${!isObject && folder !== '.' ? `${e(folder.split('/').join(' / '))} / ` : ''}${displayTitle(note)}</span></div>
    <header class="article-header">${note.notebook ? `<div class="article-notebook">${folderIcon}<span>${e(note.notebook)}</span></div>` : ''}
      <h1>${displayTitle(note)}</h1>
    </header>
    <div class="reading-grid"><aside class="toc-aside"><details class="toc" open><summary>本页目录</summary><nav aria-label="目录"><ol>${note.toc.map(item => `<li class="toc-level-${item.level}"><a href="#${e(item.id)}">${e(item.text)}</a></li>`).join('')}</ol></nav></details>
      <a class="source-link" href="${href(site, `sources/${sourcePath}`)}" download><span>Typst 源文件</span><span aria-hidden="true">↓</span></a><button class="print-button" hidden>打印 / 保存 PDF <span aria-hidden="true">↗</span></button>
    </aside><div class="article-column"><article class="typst-content" aria-label="${e(plainTitle(note))}">${note.html}</article>
      <div class="article-bottom"><a href="${returnUrl}">← 返回${returnTitle}</a></div>
      ${references.length ? `<section class="note-connections" aria-label="页面关联">${references.map(group => `<div class="connection-group" data-direction="${group.direction}"><h2>${group.title}<span>${group.notes.length}</span></h2><ul>${group.notes.map(other => `<li><a href="${e(documentUrl(site, other))}"><span>${displayTitle(other)}</span>${arrow}</a></li>`).join('')}</ul></div>`).join('')}</section>` : ''}
      ${previous || next ? `<nav class="note-pagination" aria-label="相邻${isObject ? '百科词条' : '笔记'}">
        ${previous ? `<a rel="prev" href="${e(documentUrl(site, previous))}"><span class="note-pagination-label">← 上一篇</span><span>${displayTitle(previous)}</span></a>` : ''}
        ${next ? `<a rel="next" href="${e(documentUrl(site, next))}"><span class="note-pagination-label">下一篇 →</span><span>${displayTitle(next)}</span></a>` : ''}
      </nav>` : ''}
    </div></div>
  </main>` });
}

export function pediaPage(site, objects, dev) {
  return layout(site, { title: '百科', section: 'pedia', path: 'pedia/', dev, body: `
    <main id="main" class="collection content-width">
      <header class="collection-heading"><h1>百科</h1></header>
      ${directoryBrowser(site, objects, { encyclopedia: true })}
    </main>` });
}

export function graphData(site, entries) {
  const indices = new Map(entries.map((entry, index) => [documentUrl(site, entry), index]));
  const nodes = entries.map(entry => ({
    url: documentUrl(site, entry), title: entry.title,
    titleHtml: entry.titleHtml, titleText: entry.titleText,
    collection: entry.collection === 'pedia' ? 'pedia' : 'notes',
    path: entry.slug,
  }));
  const links = [];
  const seen = new Set();
  entries.forEach((entry, source) => {
    for (const destination of entry.outgoing || []) {
      const target = indices.get(documentUrl(site, destination));
      if (target === undefined || source === target) continue;
      const pair = [Math.min(source, target), Math.max(source, target)];
      const key = pair.join(':');
      if (!seen.has(key)) { seen.add(key); links.push({ source: pair[0], target: pair[1] }); }
    }
  });
  return { nodes, links };
}

export function graphPage(site, entries, dev) {
  const data = graphData(site, entries);
  // JSON lives in a script element: titles must never terminate that element.
  const json = JSON.stringify(data).replace(/</g, '\\u003c');
  return layout(site, { title: '关系图', section: 'graph', path: 'graph/', dev, script: 'graph.js', body: `
    <main id="main" class="graph-page content-width">
      <header class="collection-heading"><h1>关系图</h1><p>笔记与百科词条之间的引用关系.</p></header>
      <div class="graph-toolbar" hidden>
        <label class="search-field">${searchIcon}<input id="graph-search" type="search" placeholder="搜索页面..." aria-label="搜索页面" autocomplete="off"></label>
        <div class="graph-controls"><button type="button" data-graph-zoom="in" aria-label="放大">+</button><button type="button" data-graph-zoom="out" aria-label="缩小">−</button><button type="button" data-graph-fit>适应视图</button></div>
      </div>
      <div class="graph-stage" hidden><svg class="graph-canvas" role="group" aria-label="页面关联图" aria-describedby="graph-help" tabindex="0"></svg></div>
      ${data.nodes.length ? '<noscript><p>请启用 JavaScript 查看关系图, 也可以浏览下方页面列表.</p></noscript>' : '<p class="graph-empty">暂时没有页面.</p>'}
      <div class="graph-footer"><div class="graph-legend">${hasCollection(site, 'notes') ? '<span class="graph-legend-notes">笔记</span>' : ''}${hasCollection(site, 'pedia') ? '<span class="graph-legend-pedia">百科</span>' : ''}</div><p>${data.nodes.length} 个页面 / ${data.links.length} 条关联</p></div>
      <p id="graph-help" class="graph-help" hidden>拖动节点可调整位置, 拖动空白处可平移. 滚动或双指操作可缩放. 点击节点可打开页面.</p>
      <p class="sr-only" data-graph-status role="status" aria-live="polite"></p>
      <details class="graph-directory" open><summary>全部页面 (${data.nodes.length})</summary><ul>${data.nodes.map(node => `<li><a href="${e(node.url)}">${displayTitle(node)}</a><span>${node.collection === 'pedia' ? '百科词条' : '笔记'}${node.collection === 'notes' && node.path.includes('/') ? ` / ${e(posix.dirname(node.path))}` : ''}</span></li>`).join('')}</ul><p data-graph-no-results hidden>没有匹配的页面.</p></details>
      <script type="application/json" id="graph-data">${json}</script>
    </main>` });
}

export function notFoundPage(site, dev) {
  return layout(site, { title: '页面未找到', dev, body: `<main id="main" class="not-found"><p class="eyebrow">404</p><h1>这个页面还没有内容.</h1><p>页面可能已移动, 或者网址有误.</p><a href="${href(site)}">返回主页 ${arrow}</a></main>` });
}

import { test, expect } from '@playwright/test';
import { mkdir, readFile, rename, rm, writeFile } from 'node:fs/promises';
import { resolve } from 'node:path';
import { randomUUID } from 'node:crypto';
import { discoverNoteFiles, encodeNotePath } from '../../scripts/note-paths.mjs';
import { createNotebookFixture } from '../fixtures.mjs';

const noteRoute = slug => `/notes/${encodeNotePath(slug)}/`;
let fixture;
let specimen;
let ideals;
let noteCount;

test.beforeAll(async ({ request }) => {
  // Compiling the complete math and diagram fixture can take over 15 seconds.
  test.setTimeout(45000);
  fixture = await createNotebookFixture();
  ({ specimen, ideals } = fixture);
  noteCount = (await discoverNoteFiles(resolve('content/notes'))).length;
  await expect.poll(async () => (await (await request.get('/notes/')).text()).includes(`data-directory="${fixture.folder}"`), { timeout: 30000 }).toBe(true);
});

test.afterAll(async ({ request }) => {
  if (!fixture) return;
  await fixture.cleanup();
  await expect.poll(async () => (await (await request.get('/notes/')).text()).includes(`data-directory="${fixture.folder}"`), { timeout: 15000 }).toBe(false);
});

test('file directory, filename search and reading navigation work without metadata', async ({ page, baseURL }) => {
  const errors = [];
  page.on('pageerror', error => errors.push(error.message));
  await page.goto('/notes/');
  await expect(page.locator('h1')).toHaveText('Notes');
  await expect(page.getByRole('navigation', { name: 'Notes directory' })).toBeVisible();
  await expect(page.locator('details[data-directory][open]')).toHaveCount(0);
  await expect(page.locator('.file-link:visible')).toHaveCount(0);
  await expect(page.locator('[data-filter], [data-kind], time')).toHaveCount(0);
  await page.keyboard.press('/');
  await expect(page.getByRole('searchbox')).toBeFocused();
  await page.getByRole('searchbox').fill(`${ideals}.typ`);
  await expect(page.locator('.file-link:visible')).toHaveCount(1);
  await expect(page.locator('.file-link:visible .file-name')).toHaveText('理想与除子');
  await page.getByRole('searchbox').fill('不存在的文稿');
  await expect(page.locator('.empty-state')).toBeVisible();
  await page.getByRole('button', { name: 'Show all notes' }).click();
  await expect(page.locator('.file-link:visible')).toHaveCount(0);
  await page.getByRole('button', { name: 'Expand all' }).click();
  await expect(page.locator('.file-link:visible')).toHaveCount(noteCount);
  await page.getByRole('searchbox').fill(`${fixture.folder} 一致化参数`);
  await expect(page.locator('.file-link:visible')).toHaveCount(1);
  await page.locator('.file-link:visible').click();
  await expect(page).toHaveURL(`${baseURL}${noteRoute(specimen)}`);
  await expect(page.locator('.typst-content math').first()).toBeVisible();
  await expect(page.locator('time, .article-meta, .article-status')).toHaveCount(0);
  expect(errors).toEqual([]);
});

test('MathML, TOC, theorem links, source downloads and 404 work', async ({ page, request }) => {
  await page.goto(noteRoute(specimen));
  const math = await page.locator('.typst-content math').evaluateAll(nodes => nodes.map(node => ({ namespace: node.namespaceURI, width: node.getBoundingClientRect().width, height: node.getBoundingClientRect().height })));
  expect(math.length).toBeGreaterThan(40);
  expect(math.every(node => node.namespace === 'http://www.w3.org/1998/Math/MathML' && node.width > 0 && node.height > 0)).toBe(true);
  const quotient = page.locator('#math-slashes math').nth(7);
  await expect(quotient).toHaveText('Ell(𝑆)={𝐸∈Grp(Sch/𝑆)}');
  await expect(quotient.locator('mfrac')).toHaveCount(0);
  await expect(page.locator('#math-slashes math').nth(5).locator('mfrac')).toHaveCount(1);
  await page.evaluate(() => document.fonts.ready);
  await quotient.screenshot({ path: test.info().outputPath('slash-quotient.png') });
  await page.locator('.toc a').filter({ hasText: '定理与证明' }).click();
  await expect(page.locator('.toc a.active')).toContainText('定理与证明');
  await page.locator('.typst-content a[href="#prop-factorization"]').click();
  await expect(page).toHaveURL(/#prop-factorization$/);
  const source = await request.get(`/sources/notes/${encodeNotePath(specimen)}.typ`);
  expect(source.status()).toBe(200);
  expect(await source.text()).toContain('#show: note\n');
  const missing = await request.get('/notes/does-not-exist/');
  expect(missing.status()).toBe(404);
  expect(await missing.text()).toContain('This page has not been written yet.');
});

test('delimiters stay fixed unless explicitly wrapped in lr', async ({ page }) => {
  for (const width of [1440, 390]) {
    await page.setViewportSize({ width, height: 900 });
    await page.goto(noteRoute(specimen));
    await page.evaluate(() => document.fonts.ready);
    const region = page.locator('#math-delimiters');
    const sizes = await region.locator('math').evaluateAll(nodes => nodes.map(math =>
      [...math.querySelectorAll('mo')].filter(node => '()[]{}|'.includes(node.textContent)).map(node => node.getBoundingClientRect().height),
    ));
    for (const [index, offset] of [[0, 0], [2, 0], [4, 2]]) {
      for (let i = 0; i < sizes[index].length; i++) expect(sizes[index][i]).toBeCloseTo(sizes[9][offset + i], 0);
    }
    for (const [fixed, scaled] of [[0, 1], [2, 3], [4, 5]]) {
      expect(sizes[scaled]).toHaveLength(sizes[fixed].length);
      for (let i = 0; i < sizes[fixed].length; i++) expect(sizes[scaled][i]).toBeGreaterThan(sizes[fixed][i] * 1.15);
    }
    expect(sizes[6][0]).toBeGreaterThan(sizes[6][1] * 1.5);
    expect(sizes[7][2]).toBeGreaterThan(sizes[7][0] * 1.15);
    expect(sizes[8][0]).toBeGreaterThan(sizes[2][0] * 1.5);
    expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1)).toBe(true);
    await region.screenshot({ path: test.info().outputPath(`delimiters-${width}.png`) });
  }
});

test('display operators stay on one line, wide formulas scroll and explicit lines remain', async ({ page }) => {
  for (const width of [1440, 390, 320]) {
    await page.setViewportSize({ width, height: 900 });
    await page.goto(noteRoute(specimen));
    await page.evaluate(() => document.fonts.ready);
    const region = page.locator('#math-operators');
    const sum = region.locator('math').first();
    expect(await sum.evaluate(math => {
      const row = math.firstElementChild;
      const first = row.firstElementChild.getBoundingClientRect();
      const last = row.lastElementChild.firstElementChild.getBoundingClientRect();
      return {
        grouped: math.children.length === 1 && row.localName === 'mrow',
        aligned: Math.abs(first.y - last.y) < 1,
        ordered: last.left > first.right,
      };
    })).toEqual({ grouped: true, aligned: true, ordered: true });
    await expect(region.locator('math > mtable > mtr')).toHaveCount(2);
    if (width <= 390) {
      const wide = region.locator('.math-block').nth(3);
      expect(await wide.evaluate(node => node.scrollWidth > node.clientWidth)).toBe(true);
      await wide.evaluate(node => { node.scrollLeft = 100; });
      expect(await wide.evaluate(node => node.scrollLeft)).toBeGreaterThan(0);
    }
    expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1)).toBe(true);
    await region.screenshot({ path: `/tmp/ain-soph-math-operators-${width}.png` });
  }
});

test('math overlines and underlines stretch with their content and preserve nesting', async ({ page }) => {
  for (const width of [1440, 390]) {
    await page.setViewportSize({ width, height: 900 });
    await page.goto(noteRoute(specimen));
    await page.evaluate(() => document.fonts.ready);
    const region = page.locator('#math-lines');
    const lines = region.locator('.math-underline, .math-overline');
    await expect(lines).toHaveCount(15);
    const layout = await lines.evaluateAll(nodes => nodes.map(node => {
      const body = node.firstElementChild.getBoundingClientRect();
      const box = node.getBoundingClientRect();
      const style = getComputedStyle(node);
      const over = node.classList.contains('math-overline');
      return {
        namespace: node.namespaceURI,
        fullWidth: box.width >= body.width - 1,
        visible: parseFloat(over ? style.borderTopWidth : style.borderBottomWidth) > 0,
        correctSide: over ? box.top < body.top : box.bottom > body.bottom,
      };
    }));
    for (const line of layout) expect(line).toEqual({
      namespace: 'http://www.w3.org/1998/Math/MathML',
      fullWidth: true, visible: true, correctSide: true,
    });
    const widths = await lines.evaluateAll(nodes => nodes.map(node => node.getBoundingClientRect().width));
    expect(Math.max(...widths)).toBeGreaterThan(Math.min(...widths) * 2);
    const textLines = await region.locator('span[style*="text-decoration"]').evaluateAll(nodes => nodes.map(node => getComputedStyle(node).textDecorationLine));
    expect(textLines).toEqual(['underline', 'overline']);
    expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1)).toBe(true);
    await region.screenshot({ path: `/tmp/ain-soph-math-lines-${width}.png` });
  }
});

test('completed tensor hats are centered in inline, display and script math', async ({ page }) => {
  await page.goto(noteRoute(specimen));
  await page.evaluate(() => document.fonts.ready);
  const region = page.locator('#math-completed-tensor');
  const accents = region.locator('mover[accent="true"]');
  await expect(accents).toHaveCount(4);
  for (const accent of await accents.all()) {
    await expect(accent.locator(':scope > mo')).toHaveAttribute('stretchy', 'true');
    const offset = await accent.evaluate(node => {
      const base = node.firstElementChild.getBoundingClientRect();
      const hat = node.lastElementChild.getBoundingClientRect();
      return Math.abs((base.left + base.right - hat.left - hat.right) / 2);
    });
    expect(offset).toBeLessThan(1);
  }
  await region.screenshot({ path: '/tmp/ain-soph-completed-tensor.png' });
});

test('tilde accents stretch over compound bases in inline, display, nested and subscript math', async ({ page }) => {
  for (const width of [1440, 390]) {
    await page.setViewportSize({ width, height: 900 });
    await page.goto(noteRoute(specimen));
    await page.evaluate(() => document.fonts.ready);
    const region = page.locator('#math-tildes');
    const accents = region.locator('mover[accent="true"]');
    await expect(accents).toHaveCount(7);
    // MathML reports the un-stretched advance width of <mo>, even when its
    // painted glyph is wide. Measure the visible accent with its base hidden.
    const sizes = [];
    for (const accent of await accents.all()) {
      await expect(accent.locator(':scope > mo')).toHaveAttribute('stretchy', 'true');
      const base = await accent.evaluate(node => {
        const base = node.firstElementChild;
        const width = base.getBoundingClientRect().width;
        base.style.visibility = 'hidden';
        return width;
      });
      const png = await accent.screenshot();
      await accent.evaluate(node => node.firstElementChild.style.removeProperty('visibility'));
      const ink = await page.evaluate(async png => {
        const image = new Image();
        image.src = `data:image/png;base64,${png}`;
        await image.decode();
        const canvas = document.createElement('canvas');
        canvas.width = image.width;
        canvas.height = image.height;
        const context = canvas.getContext('2d');
        context.drawImage(image, 0, 0);
        const { data } = context.getImageData(0, 0, image.width, image.height);
        let left = image.width, right = -1;
        for (let y = 0; y < image.height; y++) for (let x = 0; x < image.width; x++) {
          if (data[(y * image.width + x) * 4] < 180) {
            left = Math.min(left, x);
            right = Math.max(right, x);
          }
        }
        return Math.max(0, right - left + 1);
      }, png.toString('base64'));
      sizes.push({ base, ink });
    }
    for (const size of sizes.slice(1)) expect(size.ink).toBeGreaterThanOrEqual(size.base * .85);
    expect(sizes[1].ink).toBeGreaterThan(sizes[0].ink * 1.5);
    expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1)).toBe(true);
    await region.screenshot({ path: `/tmp/ain-soph-math-tildes-${width}.png` });
  }
});

test('SLATE environment headers sit above the body and quiet environments omit the rule', async ({ page }) => {
  for (const width of [1440, 390]) {
    await page.setViewportSize({ width, height: 900 });
    for (const [slug, selector] of [[specimen, '.env-definition'], [fixture.index, '.env-remark']]) {
      await page.goto(noteRoute(slug));
      await page.evaluate(() => document.fonts.ready);
      const environment = page.locator(selector).first();
      const layout = await environment.evaluate(figure => {
        const caption = figure.querySelector('figcaption');
        const body = figure.querySelector('.env-body');
        const walker = document.createTreeWalker(body, NodeFilter.SHOW_TEXT);
        let text;
        while ((text = walker.nextNode()) && !text.textContent.trim()) {}
        const range = document.createRange();
        const start = text.textContent.search(/\S/);
        range.setStart(text, start);
        range.setEnd(text, start + 1);
        const first = range.getBoundingClientRect();
        const heading = [...caption.getClientRects()].at(-1);
        const formula = body.querySelector('.math-block')?.getBoundingClientRect();
        return {
          sameLine: Math.min(first.bottom, heading.bottom) > Math.max(first.top, heading.top),
          bodyBelow: first.top >= heading.bottom,
          ruled: getComputedStyle(figure).borderLeftStyle !== 'none',
          formulaBelow: !formula || formula.top >= first.bottom,
        };
      });
      expect(layout).toEqual({ sameLine: false, bodyBelow: true, ruled: selector === '.env-definition', formulaBelow: true });
      expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1)).toBe(true);
      await environment.screenshot({ path: `/tmp/slate-environment-${selector.slice(1)}-${width}.png` });
    }
  }
});

test('Fletcher diagrams render at their natural size, center, scroll and retain references', async ({ page }) => {
  await page.goto(noteRoute(specimen));
  await page.evaluate(() => document.fonts.ready);
  const diagrams = page.locator('.note-diagram .diagram-scroll > svg');
  await expect(diagrams).toHaveCount(7);
  const sizes = await diagrams.evaluateAll(nodes => nodes.map(svg => ({
    namespace: svg.namespaceURI,
    width: svg.getBoundingClientRect().width,
    height: svg.getBoundingClientRect().height,
    ratio: svg.viewBox.baseVal.width / svg.viewBox.baseVal.height,
    geometry: svg.getBBox().width,
  })));
  for (const size of sizes) {
    expect(size.namespace).toBe('http://www.w3.org/2000/svg');
    expect(size.width).toBeGreaterThan(50);
    expect(size.height).toBeGreaterThan(20);
    expect(size.geometry).toBeGreaterThan(0);
    expect(size.width / size.height).toBeCloseTo(size.ratio, 2);
  }
  for (const id of ['simplex-filled', 'simplex-hollow']) {
    const simplex = page.locator(`#${id}`);
    expect(await simplex.evaluate(figure => figure.namespaceURI)).toBe('http://www.w3.org/1999/xhtml');
    await expect(simplex.locator('.diagram-scroll > svg')).toBeVisible();
    await simplex.screenshot({ path: `/tmp/ain-soph-${id}.png` });
  }
  await page.locator('.diagram-row').screenshot({ path: '/tmp/ain-soph-diagram-row.png' });
  const square = page.locator('#commutative-square');
  expect(await square.locator('.diagram-scroll').evaluate(region => {
    const outer = region.getBoundingClientRect();
    const inner = region.querySelector('svg').getBoundingClientRect();
    return Math.abs((inner.left - outer.left) - (outer.right - inner.right));
  })).toBeLessThan(2);
  await page.locator('.typst-content a[href="#commutative-square"]').click();
  await expect(square).toBeInViewport();
  await square.screenshot({ path: '/tmp/ain-soph-fletcher-desktop.png' });
  await page.setViewportSize({ width: 320, height: 900 });
  const wide = page.locator('#long-diagram .diagram-scroll');
  expect(await wide.evaluate(region => region.scrollWidth > region.clientWidth)).toBe(true);
  await wide.evaluate(region => { region.scrollLeft = 100; });
  expect(await wide.evaluate(region => region.scrollLeft)).toBeGreaterThan(0);
  expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1)).toBe(true);
  await square.screenshot({ path: '/tmp/ain-soph-fletcher-mobile.png' });
});

test('function plots fit the reading column on desktop, mobile and print', async ({ page }) => {
  await page.goto(noteRoute(specimen));
  await page.evaluate(() => document.fonts.ready);
  const plot = page.locator('#trigonometric-plot');
  await expect(plot.locator('.function-plot')).toHaveAttribute('role', 'img');
  await expect(plot.locator('.function-plot')).toHaveAttribute('aria-label', /正弦与余弦/);
  await expect(plot.locator('figcaption')).toContainText('正弦与余弦');
  for (const width of [1280, 390, 320]) {
    await page.setViewportSize({ width, height: 900 });
    for (const region of await page.locator('.function-plot').all()) {
      const size = await region.evaluate(node => {
        const svg = node.querySelector('svg');
        const box = svg.getBoundingClientRect();
        const outer = node.getBoundingClientRect();
        return { width: box.width, height: box.height, available: outer.width,
          ratio: svg.viewBox.baseVal.width / svg.viewBox.baseVal.height,
          centered: Math.abs(box.left - outer.left - (outer.right - box.right)),
          scroll: node.scrollWidth - node.clientWidth };
      });
      expect(size.width).toBeGreaterThan(230);
      expect(size.width).toBeLessThanOrEqual(Math.min(354, size.available + 1));
      expect(size.width / size.height).toBeCloseTo(size.ratio, 2);
      expect(size.centered).toBeLessThan(2);
      expect(size.scroll).toBeLessThanOrEqual(1);
      const spacing = await region.locator('path[fill="#ccd5dd"]').evaluateAll(dots => {
        const centers = dots.map(dot => {
          const box = dot.getBoundingClientRect();
          return [box.x + box.width / 2, box.y + box.height / 2];
        });
        return [0, 1].map(axis => {
          const values = [...new Set(centers.map(point => point[axis]))].sort((a, b) => a - b);
          return values[1] - values[0];
        });
      });
      expect(spacing[0]).toBeGreaterThan(0);
      expect(spacing[0]).toBeCloseTo(spacing[1], 2);
    }
    await plot.screenshot({ path: `/tmp/liber-function-plot-${width}.png` });
    const implicit = page.locator('#implicit-curves');
    const circle = implicit.locator('path[stroke="#29323b"][stroke-width="1.15"]').first();
    const circleRatio = await circle.evaluate(path => {
      const box = path.getBBox();
      return box.width / box.height;
    });
    expect(circleRatio).toBeCloseTo(1, 2);
    await implicit.screenshot({ path: `/tmp/liber-implicit-plot-${width}.png` });
  }
  await page.locator('a[href="#trigonometric-plot"]').click();
  await expect(plot).toBeInViewport();
  await page.emulateMedia({ media: 'print' });
  await expect(plot.locator('svg')).toBeVisible();
});

test('desktop and mobile have no horizontal page overflow or missing assets', async ({ page }) => {
  const failures = [];
  page.on('response', response => { if (response.status() >= 400) failures.push(response.url()); });
  for (const width of [1440, 768, 390, 320]) {
    await page.setViewportSize({ width, height: 900 });
    for (const route of ['/', '/notes/', ...[fixture.index, ideals, specimen].map(noteRoute)]) {
      await page.goto(route);
      await page.evaluate(() => document.fonts.ready);
      expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1), `${route} at ${width}px`).toBe(true);
      await expect(page.locator('h1')).toBeVisible();
    }
  }
  expect(failures).toEqual([]);
  await page.setViewportSize({ width: 1440, height: 1000 });
  await page.goto('/notes/');
  await page.screenshot({ path: '/tmp/ain-soph-home-desktop.png', fullPage: true });
  await page.goto(noteRoute(specimen));
  await page.screenshot({ path: '/tmp/ain-soph-note-desktop.png', fullPage: true });
  await page.setViewportSize({ width: 390, height: 844 });
  await page.goto('/notes/');
  await page.screenshot({ path: '/tmp/ain-soph-home-mobile.png', fullPage: true });
  await page.goto(noteRoute(specimen));
  await page.screenshot({ path: '/tmp/ain-soph-note-mobile.png', fullPage: true });
});

test('content is readable without JavaScript', async ({ browser, baseURL }) => {
  const context = await browser.newContext({ javaScriptEnabled: false, reducedMotion: 'reduce' });
  const page = await context.newPage();
  await page.goto(`${baseURL}/notes/`);
  await expect(page.locator('.file-link')).toHaveCount(noteCount);
  await page.locator(`[data-directory="${fixture.folder}"] > summary`).click();
  await page.locator(`[data-directory="${fixture.folder}/写作"] > summary`).click();
  await page.locator(`.file-link[href="${noteRoute(specimen)}"]`).click();
  await expect(page.locator('.typst-content math').first()).toBeVisible();
  await expect(page.locator('.toc a').first()).toBeVisible();
  await page.locator(`.typst-content a[href="${noteRoute(ideals)}"]`).click();
  await expect(page.locator('.article-header h1')).toHaveText('理想与除子');
  await expect(page.locator(`[data-direction="incoming"] a[href="${noteRoute(specimen)}"]`)).toBeVisible();
  await context.close();
});

test('nested notebooks, filename and folder renames, references and live changes work', async ({ page, request, baseURL }) => {
  test.setTimeout(60000);
  const folder = `browser-fixture-${randomUUID()}`;
  const movedFolder = `${folder}-改名后的笔记本`;
  const slug = `${folder}/自动编译验证`;
  const fixture = resolve(`content/notes/${slug}.typ`);
  let targetSlug = `${folder}/子目录/目标 笔记`;
  let targetFile = resolve(`content/notes/${targetSlug}.typ`);
  const output = resolve(`.build/dev/notes/${slug}/index.html`);
  let valid = '#import "../../template.typ": *\n#show: note\n= 本篇正文\n$ x^2 + y^2 = z^2 $\n#note-ref("./子目录/目标 笔记.typ", target: <external-only>)\n';
  const targetSource = '#import "../../../template.typ": *\n#show: note\n= 独立主题\n#theorem(title: "被其他笔记引用")[目标笔记独有的正文.] <external-only>\n#note-ref("../自动编译验证.typ")\n';
  try {
    await page.goto('/notes/');
    await mkdir(resolve(`content/notes/${folder}/子目录`), { recursive: true });
    await writeFile(targetFile, targetSource);
    await writeFile(fixture, valid);
    const entry = page.locator('.file-link').filter({ hasText: '自动编译验证' });
    await expect(entry).toHaveCount(1, { timeout: 15000 });
    await expect(entry).not.toBeVisible();
    await page.getByRole('button', { name: 'Expand all' }).click();
    await expect(entry).toBeVisible();
    await page.getByRole('button', { name: 'Collapse all' }).click();
    await expect(entry).not.toBeVisible();
    await page.getByRole('searchbox').fill(`${slug}.typ`);
    await expect(entry).toBeVisible();
    await expect(page.locator('.file-link:visible')).toHaveCount(1);
    await page.getByRole('searchbox').fill('');
    await expect(entry).not.toBeVisible();
    await page.getByRole('button', { name: 'Expand all' }).click();
    await expect(entry).toBeVisible();
    const noJsContext = await page.context().browser().newContext({ javaScriptEnabled: false, reducedMotion: 'reduce' });
    const noJsPage = await noJsContext.newPage();
    await noJsPage.bringToFront();
    await noJsPage.goto(`${baseURL}/notes/`);
    await expect(noJsPage.locator('.file-link').filter({ hasText: '自动编译验证' })).not.toBeVisible();
    await noJsPage.locator(`[data-directory="${folder}"] > summary`).click();
    await expect(noJsPage.locator('.file-link').filter({ hasText: '自动编译验证' })).toBeVisible();
    await noJsPage.locator(`[data-directory="${folder}"] > summary`).click();
    await expect(noJsPage.locator('.file-link').filter({ hasText: '自动编译验证' })).not.toBeVisible();
    await noJsContext.close();
    await page.bringToFront();
    await page.setViewportSize({ width: 320, height: 900 });
    expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1)).toBe(true);
    await page.setViewportSize({ width: 1280, height: 900 });
    await entry.click();
    await expect(page.locator('.typst-content')).not.toContainText('目标笔记独有的正文');
    await expect(page.locator('.article-header h1')).toHaveText('自动编译验证');
    await expect(page.locator('.article-notebook')).toHaveText(folder);
    await expect(page.locator('.note-reference')).toContainText('目标 笔记 / Theorem');
    await page.locator('.note-reference').click();
    await expect(page).toHaveURL(`${baseURL}/notes/${encodeNotePath(targetSlug)}/#external-only`);
    await expect(page.locator('.article-header h1')).toHaveText('目标 笔记');
    await expect(page.locator('.article-notebook')).toHaveText('子目录');
    await expect(page.locator('#external-only')).toBeInViewport();
    expect((await request.get(`/sources/notes/${encodeNotePath(targetSlug)}.typ`)).status()).toBe(200);
    await page.locator('[data-direction="incoming"] a').click();
    await expect(page).toHaveURL(`${baseURL}${noteRoute(slug)}`);
    const oldTargetSlug = targetSlug;
    targetSlug = `${folder}/子目录/目标标题已更新`;
    const renamedFile = resolve(`content/notes/${targetSlug}.typ`);
    await rename(targetFile, renamedFile);
    targetFile = renamedFile;
    valid = valid.replace('目标 笔记.typ', '目标标题已更新.typ');
    await writeFile(fixture, valid);
    await expect(page.locator('.note-reference')).toContainText('目标标题已更新', { timeout: 15000 });
    await expect(page.locator('.note-reference')).toHaveAttribute('href', `${noteRoute(targetSlug)}#external-only`);
    expect((await request.get(noteRoute(oldTargetSlug))).status()).toBe(404);
    const lastGood = await readFile(output, 'utf8');
    await writeFile(fixture, valid.replace('<external-only>', '<missing-label>'));
    await expect(page.locator('#typst-build-error')).toContainText('missing-label', { timeout: 15000 });
    expect(await readFile(output, 'utf8')).toEqual(lastGood);
    await writeFile(fixture, valid + '\n#unknown-function()');
    await expect(page.locator('#typst-build-error')).toContainText('unknown variable', { timeout: 15000 });
    expect(await readFile(output, 'utf8')).toEqual(lastGood);
    await writeFile(fixture, valid);
    await expect(page.locator('#typst-build-error')).toHaveCount(0, { timeout: 15000 });
    await expect(page.locator('.typst-content math')).toBeVisible();
    // Delete just one end of a mutual reference while its page is open.
    await page.locator('.note-reference').click();
    await expect(page.locator('.article-header h1')).toHaveText('目标标题已更新');
    await rm(targetFile);
    await expect(page.locator('h1')).toHaveText('This page has not been written yet.', { timeout: 15000 });
    expect((await request.get(noteRoute(targetSlug))).status()).toBe(404);
    expect((await request.get(`/sources/notes/${encodeNotePath(targetSlug)}.typ`)).status()).toBe(404);
    await page.goto(noteRoute(slug));
    await expect(page.locator('.note-reference-missing')).toHaveText('目标标题已更新');
    await expect(page.locator('.note-reference, .note-connections, #typst-build-error')).toHaveCount(0);
    expect(await readFile(fixture, 'utf8')).toBe(valid);
    await page.goto('/notes/');
    await expect(page.locator(`.file-link[href="${noteRoute(slug)}"]`)).toHaveCount(1);
    await expect(page.locator(`.file-link[href="${noteRoute(targetSlug)}"], [data-directory="${folder}/子目录"]`)).toHaveCount(0);
    // Restoring the file restores automatic link text and backlinks.
    await page.goto(noteRoute(slug));
    await writeFile(targetFile, targetSource);
    await expect(page.locator('.note-reference')).toHaveText(/目标标题已更新 \/ Theorem/, { timeout: 15000 });
    await expect(page.locator('.note-reference-missing')).toHaveCount(0);
    await expect(page.locator('[data-direction="incoming"] a')).toHaveCount(1);
    await page.goto('/notes/');
    // Moving a notebook preserves its internal relative references.
    await rename(resolve(`content/notes/${folder}`), resolve(`content/notes/${movedFolder}`));
    await expect(page.locator(`[data-directory="${movedFolder}"] > summary .directory-name`)).toHaveText(movedFolder, { timeout: 15000 });
    await expect(page.locator(`[data-directory="${folder}"]`)).toHaveCount(0);
    await page.locator(`[data-directory="${movedFolder}"] > summary`).click();
    await entry.click();
    await expect(page.locator('.article-header h1')).toHaveText('自动编译验证');
    await expect(page.locator('.article-notebook')).toHaveText(movedFolder);
    await expect(page.locator('.note-reference')).toHaveAttribute('href', `${noteRoute(targetSlug.replace(folder, movedFolder))}#external-only`);
    await page.goto('/notes/');
    await rm(resolve(`content/notes/${movedFolder}`), { recursive: true });
    await expect(page.locator('.file-link').filter({ hasText: '自动编译验证' })).toHaveCount(0, { timeout: 15000 });
    for (const path of [slug, targetSlug, slug.replace(folder, movedFolder), targetSlug.replace(folder, movedFolder)]) {
      expect((await request.get(noteRoute(path))).status()).toBe(404);
    }
  } finally {
    await rm(resolve(`content/notes/${folder}`), { recursive: true, force: true });
    await rm(resolve(`content/notes/${movedFolder}`), { recursive: true, force: true });
  }
});

test('a save with unchanged output preserves expanded folders and search without reloading', async ({ page }) => {
  await page.goto('/notes/');
  const search = page.getByRole('searchbox');
  await search.fill(fixture.folder);
  const folder = page.locator(`details[data-directory="${fixture.folder}"]`);
  await expect(folder).toHaveAttribute('open', '');
  await page.evaluate(() => {
    window.testBuildEvents = [];
    window.testBuildStream = new EventSource('/__dev/events');
    window.testBuildStream.onmessage = ({ data }) => window.testBuildEvents.push(JSON.parse(data));
  });
  try {
    await expect.poll(() => page.evaluate(() => window.testBuildEvents?.length || 0)).toBeGreaterThan(0);
    const revision = await page.evaluate(() => window.testBuildEvents[0].revision);
    const input = resolve(`content/notes/${specimen}.typ`);
    await writeFile(input, await readFile(input));
    // Wait for the actual rebuild event, instead of a fixed delay or a retry.
    await expect.poll(() => page.evaluate(() => window.testBuildEvents?.length || 0), { timeout: 15000 }).toBeGreaterThan(1);
    expect(await page.evaluate(() => window.testBuildEvents.map(event => event.revision))).toEqual(expect.arrayContaining([revision, revision]));
    expect(await page.evaluate(() => window.testBuildEvents.every(event => event.revision === window.testBuildEvents[0].revision))).toBe(true);
    await expect(search).toHaveValue(fixture.folder);
    await expect(folder).toHaveAttribute('open', '');
  } finally {
    await page.evaluate(() => window.testBuildStream?.close());
  }
});

test('folded content starts closed and supports keyboard, nesting and MathML without JavaScript', async ({ browser, request, baseURL }) => {
  const slug = `browser-fold-${randomUUID()}`;
  const input = resolve(`content/notes/${slug}.typ`);
  try {
    await writeFile(input, `#import "../template.typ": *
#show: note
= 折叠内容
#fold(title: [查看 $x^2$ 的证明])[
  #proof[
    折叠中的证明正文.

    $ (a + b)^2 = a^2 + 2 a b + b^2 $
  ]
  #fold(title: "计算细节")[嵌套的补充说明.]
]
#fold[使用默认标题的内容.]
`);
    await expect.poll(async () => (await request.get(noteRoute(slug))).status(), { timeout: 15000 }).toBe(200);
    for (const javaScriptEnabled of [true, false]) {
      const context = await browser.newContext({ javaScriptEnabled, reducedMotion: 'reduce', viewport: { width: 390, height: 844 } });
      try {
        const page = await context.newPage();
        await page.goto(`${baseURL}${noteRoute(slug)}`);
        await expect(page.locator('.note-fold[open]')).toHaveCount(0);
        const outer = page.locator('.note-fold').first();
        const summary = outer.locator(':scope > summary');
        const proof = outer.locator('.proof');
        await expect(proof).not.toBeVisible();
        await expect(summary.locator('math')).toBeVisible();
        await summary.focus();
        await page.keyboard.press('Enter');
        await expect(proof).toBeVisible();
        const formula = proof.locator('math[display="block"]');
        await expect(formula).toBeVisible();
        expect(await formula.evaluate(node => node.namespaceURI)).toBe('http://www.w3.org/1998/Math/MathML');
        const nested = outer.locator('.note-fold');
        await expect(nested.locator('.note-fold-body')).not.toBeVisible();
        await nested.locator('summary').click();
        await expect(nested.locator('.note-fold-body')).toBeVisible();
        await expect(page.locator('.note-fold').last().locator('summary')).toHaveText('Show details');
        expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth + 1)).toBe(true);
        if (javaScriptEnabled) await outer.screenshot({ path: test.info().outputPath('fold-open.png') });
        await summary.focus();
        await page.keyboard.press('Space');
        await expect(proof).not.toBeVisible();
      } finally { await context.close(); }
    }
  } finally {
    await rm(input, { force: true });
    await expect.poll(async () => (await request.get(noteRoute(slug))).status(), { timeout: 15000 }).toBe(404);
  }
});

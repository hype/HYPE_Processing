/*  The wall is a strict square system on a 200px pitch: every tile is 1, 2 or 4 cells
   square, each showing one of the 900 x 900 PNGs in images/ (always the original file; the
   browser scales it). Each set of images is led by a dark title tile, which is a marker, not a link.
   The wall is endless in both directions and loops through the 42 sets. */
const SETS = window.SITE.sets, ROOT = window.SITE.root, CELL = 200, BAND = 12;   // CELL: the grid pitch aimed for, in px; tiles are 1, 2 or 4 cells (about 200, 400, 800)
let COLS = 8;                                          // set on resize
const DEBUG = window.SITE.debug === true;             // content.js: the grid and colours only, no images
const C = window.SITE.colors, GAP = window.SITE.spacing;   // colours and the space between squares come from js/content.js
for (const k in C) document.documentElement.style.setProperty('--' + k, C[k]);
const mod = (n, m) => ((n % m) + m) % m, clamp = (v, a, b) => v < a ? a : v > b ? b : v;

/* the sequence: title, images, title, images … */
const items = [];
SETS.forEach((s, si) => {
  s.at = items.length;
  items.push({ title: true, set: si, name: s.name });
  s.entries.forEach((e, n) => items.push({ src: ROOT + e.image, set: si, n, label: e.name }));
});
/* each image draws its size at random when the page loads (half 1 cell, about four in ten 2, about one in eight 4),
   so every reload lays the wall out differently; the sizes then hold for as long as the page is open */
items.forEach((it, i) => { it.i = i; const h = Math.random(); it.size = it.title ? 2 : h < 0.5 ? 1 : h < 0.88 ? 2 : 4; });
const item = p => items[mod(p, items.length)];

/* square packing, one band of 12 rows at a time: first free cell, the item's own size if it fits,
   otherwise half that. 1 x 1 always fits, so there are never holes.
   A title is always 2 x 2. On a band's last row it hangs one row into the band packed next (`carry`
   is what the previous band hung into this one); where a neighbour is in the way, a blank plate
   holds the cell and the title takes the next cell with room. */
function pack(pos, dir, carry) {
  const occ = new Uint8Array((BAND + 1) * COLS), tiles = [];
  let p = pos;
  for (const x of carry) occ[x] = 1;
  for (let y = 0; y < BAND; y++) for (let x = 0; x < COLS; x++) {
    if (occ[y * COLS + x]) continue;
    const q = dir > 0 ? p : p - 1, it = item(q), rows = it.title ? BAND + 1 : BAND;
    let s = it.size;
    fit: for (; s > 1; s >>= 1) {
      if (x + s > COLS || y + s > rows) continue;
      for (let b = y; b < y + s; b++) for (let a = x; a < x + s; a++) if (occ[b * COLS + a]) continue fit;
      break;
    }
    const blank = it.title && s < 2;
    if (blank) s = 1;
    for (let b = y; b < y + s; b++) occ.fill(1, b * COLS + x, b * COLS + x + s);
    const t = dir > 0 ? { x, y, s } : { x: COLS - x - s, y: BAND - y - s, s };            // bands before the origin are packed mirrored
    if (blank) { t.blank = true; tiles.push(t); continue; }
    t.p = q; t.it = it; tiles.push(t);
    p += dir;
  }
  const over = [];
  for (let x = 0; x < COLS; x++) if (occ[BAND * COLS + x]) over.push(x);
  return { tiles, over, a: dir > 0 ? pos : p, b: dir > 0 ? p : pos };
}
const bands = new Map();
function band(k) {
  let c = bands.get(k);
  if (!c) { c = k === 0 ? pack(0, 1, []) : k > 0 ? pack(band(k - 1).b, 1, band(k - 1).over) : pack(band(k + 1).a, -1, k === -1 ? [] : band(k + 1).over); bands.set(k, c); }
  return c;
}
function rowOf(p, k) {                                    // absolute row of sequence position p, walking from band k
  let b = band(k);
  while (b.a > p) b = band(--k);
  while (b.b <= p) b = band(++k);
  return k * BAND + b.tiles.find(t => t.p === p).y;
}

/* images: the original PNG is decoded once and kept as a bitmap at the size it is shown */
const cache = new Map(), queue = [], seen = new Map();   // seen: per image, when its one and only fade began, and a small copy kept for good
let loading = 0;
const FADE = 1000, STAGGER = 600;                        // ms an image takes to fade in over its coloured square, and the longest random wait before it starts
function picture(it, px) {
  const key = it.src + '@' + px;                         // the same image can sit in squares of different sizes: one bitmap per size
  let e = cache.get(key);
  if (e) { cache.delete(key); cache.set(key, e); return e; }
  e = { bmp: null }; cache.set(key, e); queue.push([it.src, px, e, key]); pump();
  if (cache.size > 320) { const [k, old] = cache.entries().next().value; cache.delete(k); if (old.bmp) old.bmp.close(); }
  return e;
}
function pump() {
  while (loading < 6 && queue.length) {
    const [src, px, e, key] = queue.pop(), im = new Image();
    loading++;
    const done = () => { loading--; dirty = true; pump(); };
    im.onload = () => {
      let s = seen.get(src);
      if (!s) { seen.set(src, s = { at: 0, thumb: null }); createImageBitmap(im, { resizeWidth: 96, resizeHeight: 96, resizeQuality: 'high' }).then(b => { s.thumb = b; }); }
      createImageBitmap(im, { resizeWidth: px, resizeHeight: px, resizeQuality: 'high' }).then(b => {
        if (cache.get(key) !== e) return b.close();
        e.bmp = b; if (!s.at) s.at = performance.now() + Math.random() * STAGGER;       // an image fades in once, the first time it is ever shown
      }).finally(done);
    };
    im.onerror = done;
    im.src = src;
  }
}

const cv = document.querySelector('canvas'), ctx = cv.getContext('2d', { alpha: false }), rail = document.getElementById('rail'), box = document.getElementById('box');
let W = 0, H = 0, u = CELL, dpr = 1, y = 0, ty = 0, dirty = true, shown = [], curP = 0, curK = 0, curSet = -1, pin = -1, down = null, moved = 0;
/* the menu: the about block from content.js, then one name per set */
const A = window.SITE.about;
rail.innerHTML = (A ? `<div id="about"><h1>${A.title}</h1>${A.lines.map(l => l === '-' ? '<hr>' : `<p>${l}</p>`).join('')}</div>` : '')
  + `<nav>${SETS.map((s, i) => `<a data-i="${i}">${s.name}</a>`).join('')}</nav>`;
const about = document.getElementById('about'), nav = rail.lastElementChild;
if (about) { about.style.fontFamily = A.typeface; about.style.fontSize = A.typeSize + 'px'; about.style.lineHeight = A.lineSpacing + 'px'; about.firstElementChild.style.fontSize = about.firstElementChild.style.lineHeight = A.titleSize + 'px'; }

function resize() {
  W = innerWidth; H = innerHeight; dpr = Math.min(devicePixelRatio || 1, 2);
  cv.width = Math.round(W * dpr); cv.height = Math.round(H * dpr);
  /* the window is cut into columns as close to CELL px as fit exactly; the menu is the last column
     (so it is as wide as the smallest square) and the wall fills all the others,
     flush with the left edge */
  const old = u, cols = Math.max(2, Math.round(W / CELL) - 1);
  if (cols !== COLS) { COLS = cols; bands.clear(); }
  u = (W + GAP) / (COLS + 1); y = y / old * u; ty = ty / old * u;
  rail.style.width = Math.round(W - COLS * u) + 'px';
  for (const e of cache.values()) if (e.bmp) e.bmp.close();
  cache.clear(); queue.length = 0;
  const M = window.SITE.menu, lh = clamp((H - 40 - (about ? about.offsetHeight : 0)) / SETS.length, 10, M.lineSpacing);          // type and spacing from content.js, eased down only if the window is too short for all the names
  rail.style.fontFamily = M.typeface; rail.style.fontWeight = M.typeWeight; rail.style.setProperty('--menuPaddingLeft', M.paddingLeft + 'px');
  rail.style.lineHeight = lh + 'px'; rail.style.fontSize = Math.min(M.typeSize, lh * M.typeSize / M.lineSpacing) + 'px';
  dirty = true;
}

/* the folder name (24pt, shrunk only if wider than the tile) with the number of examples under it
   (16pt); the pair is centred both ways */
function titleTile(t, x, w) {
  const name = t.it.name, room = w * 0.88, sub = 64 / 3, lead = 10;      // 16pt = 21.33px
  let size = 32;                                           // 24pt
  ctx.font = `700 ${size}px Helvetica,Arial,sans-serif`;
  const wide = ctx.measureText(name).width;
  if (wide > room) { size *= room / wide; ctx.font = `700 ${size}px Helvetica,Arial,sans-serif`; }
  const cx = x[0] + w / 2, top = x[1] + (w - size - lead - sub) / 2;
  ctx.textAlign = 'center'; ctx.textBaseline = 'middle';
  ctx.fillStyle = C.titleText; ctx.fillText(name, cx, top + size / 2);
  ctx.font = `700 ${sub}px Helvetica,Arial,sans-serif`;
  ctx.fillStyle = C.titleCount; ctx.fillText('examples ' + SETS[t.it.set].entries.length, cx, top + size + lead + sub / 2);
  ctx.textAlign = 'left';
}
/* everything is placed in whole device pixels (the screen's own pixels, not CSS px), and each image is
   decoded at exactly the size it is shown, so it is copied to the screen 1:1 and never resampled twice */
function draw() {
  const D = v => Math.round(v * dpr), G = D(GAP), yd = D(y);
  ctx.setTransform(1, 0, 0, 1, 0, 0); ctx.fillStyle = C.background; ctx.fillRect(0, 0, cv.width, cv.height);
  const r0 = y / u, r1 = r0 + H / u, area = new Map();
  let best = null;
  shown = [];
  for (let k = Math.floor(r0 / BAND) - 1; (k - 1) * BAND < r1; k++) for (const t of band(k).tiles) {   // one band extra each side: titles can hang over
    const row = k * BAND + t.y;
    if (row + t.s <= r0 || row >= r1) continue;
    const x0 = D(t.x * u), y0 = D(row * u) - yd, w = D((t.x + t.s) * u) - G - x0, h = D((row + t.s) * u) - G - D(row * u);   // GAP between neighbours, none at the wall's edges
    const tint = () => { ctx.fillStyle = t.c || (t.c = C.blankSquares[Math.floor(Math.random() * C.blankSquares.length)]); ctx.fillRect(x0, y0, w, h); };   // each square picks its colour once and keeps it
    if (t.blank || (DEBUG && !t.it.title)) tint();
    else if (t.it.title) {
      ctx.fillStyle = C.titleBackground; ctx.fillRect(x0, y0, w, h);
      ctx.setTransform(dpr, 0, 0, dpr, 0, 0); titleTile(t, [x0 / dpr, y0 / dpr], w / dpr); ctx.setTransform(1, 0, 0, 1, 0, 0);
    } else {
      /* until its image first arrives the square is one of the blankSquares colours, and the image then
         fades in over it, once. After that it never fades again: if its bitmap has been dropped from
         memory (or it turns up at a new size) the small copy stands in for the moment it takes to redecode */
      const e = picture(t.it, Math.ceil(t.s * u * dpr) + 1 - G), s = seen.get(t.it.src);        // the bitmap is never smaller than the square; the spare pixel is cropped
      const a = s && s.at ? clamp((performance.now() - s.at) / FADE, 0, 1) : 0;
      if (a < 1) { tint(); if (a > 0 || (s && s.at)) dirty = true; }
      if (a > 0) {
        ctx.globalAlpha = a;
        if (e.bmp) ctx.drawImage(e.bmp, 0, 0, w, h, x0, y0, w, h); else if (s.thumb) ctx.drawImage(s.thumb, x0, y0, w, h);
        ctx.globalAlpha = 1;
      }
    }
    shown.push({ t, x0: x0 / dpr, y0: y0 / dpr, w: w / dpr, h: h / dpr });
    if (t.it) { const a = Math.max(0, Math.min(r1, row + t.s) - Math.max(r0, row)) * t.s; area.set(t.it.set, (area.get(t.it.set) || 0) + a); if (!best || a > best.a) best = { a, p: t.p, k }; }
  }
  let set = 0, most = -1;                                // the rail follows whichever set fills most of the screen
  for (const [s, a] of area) if (a > most) { most = a; set = s; }
  if (pin >= 0) set = pin;
  if (best) { curP = best.p; curK = best.k; }
  if (set !== curSet) { if (curSet >= 0) nav.children[curSet].classList.remove('on'); nav.children[curSet = set].classList.add('on'); }
}
const hit = (px, py) => !DEBUG && shown.find(s => px >= s.x0 && py >= s.y0 && px < s.x0 + s.w && py < s.y0 + s.h);

addEventListener('resize', resize);
addEventListener('wheel', e => { if (rail.contains(e.target) && rail.scrollHeight > rail.clientHeight) return;   // a window too short for the whole menu: the wheel scrolls the menu
  e.preventDefault(); if (box.style.display !== 'flex') { ty += (e.deltaMode === 1 ? 32 : 1) * e.deltaY; pin = -1; } }, { passive: false });
addEventListener('keydown', e => {
  const d = { ArrowDown: 1, ArrowUp: -1, PageDown: 7, PageUp: -7, ' ': 7 }[e.key];
  if (e.key === 'Escape') box.style.display = 'none'; else if (d) { ty += d * 110; pin = -1; }
});
cv.addEventListener('pointerdown', e => { cv.setPointerCapture(e.pointerId); down = e.clientY; moved = 0; });
cv.addEventListener('pointermove', e => {
  if (down != null) { const d = e.clientY - down; down = e.clientY; moved += Math.abs(d); y -= d; ty -= d; dirty = true; pin = -1; cv.style.cursor = 'grabbing'; return; }
  const s = hit(e.clientX, e.clientY);
  cv.style.cursor = s && s.t.it && !s.t.it.title ? 'pointer' : 'default';        // title tiles are markers, not links
});
cv.addEventListener('pointerup', () => { down = null; cv.style.cursor = 'default'; });
cv.addEventListener('pointercancel', () => { down = null; });
cv.addEventListener('click', e => {
  const s = moved < 5 && hit(e.clientX, e.clientY);
  if (s && s.t.it && !s.t.it.title) { box.firstElementChild.src = s.t.it.src; box.lastElementChild.textContent = SETS[s.t.it.set].name + ' / ' + s.t.it.label; box.style.display = 'flex'; }
});
box.addEventListener('click', () => { box.style.display = 'none'; });
rail.addEventListener('click', e => {
  const i = e.target.dataset.i;
  if (i == null) return;
  const n = items.length, at = SETS[+i].at, p = at + n * Math.round((curP - at) / n);       // the nearest copy of that set in the loop
  ty = rowOf(p, curK) * u - u * 0.5; pin = +i;           // keep the clicked name lit until the next scroll
});

resize();
let last = performance.now();
(function frame(now) {
  const dt = Math.min(0.05, (now - last) / 1000); last = now;
  if (Math.abs(ty - y) > 0.3) { y += (ty - y) * (1 - Math.exp(-dt * 9)); dirty = true; }
  if (dirty) { dirty = false; draw(); }
  requestAnimationFrame(frame);
})(last);

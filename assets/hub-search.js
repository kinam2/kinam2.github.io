(() => {
  const out = document.querySelector('.hub-search-out');
  const toggle = document.querySelector('.hub-search-toggle');
  const input = document.querySelector('.hub-search-input');
  if (!out || !toggle || !input) return;
  const status = out.querySelector('.hub-search-status');
  const list = out.querySelector('.hub-search-list');
  const hide = Array.from(document.querySelectorAll(out.dataset.hide || '[data-hub-list]'));
  const sections = out.dataset.sections.split(',').map(s => s.trim()).filter(Boolean);
  const names = { pali: '빠알리 문법', waharaka: '와하라까 테로 법문', puredhamma: '퓨어담마', sutta: '경전해설', inquiry: '탐구', reflections: '비유' };
  const normalize = value => value.normalize('NFD').replace(/\p{M}/gu, '').toLowerCase().normalize('NFC').replace(/[^\p{L}\p{N}]+/gu, ' ').trim();
  const fold = c => c.normalize('NFD').replace(/\p{M}/gu, '').toLowerCase().normalize('NFC');
  let data, task, failed = false, timer;

  function load() {
    if (task) return;
    failed = false;
    task = Promise.all(sections.map(key => fetch(out.dataset.base + key + '.json')
      .then(r => { if (!r.ok) throw new Error('index'); return r.json(); })
      .then(items => items.map(item => ({ ...item, s: key })))))
      .then(all => {
        const seen = new Set();
        data = all.flat().filter(e => !seen.has(e.u) && seen.add(e.u)).map(e => {
          const blocks = e.p.map(text => ({ text, key: normalize(text) }));
          return { url: e.u, title: e.t, section: e.s, tkey: normalize(e.t + ' ' + (e.k || '')), blocks, bkey: blocks.map(b => b.key).join(' ') };
        });
      })
      .catch(() => { failed = true; task = undefined; })
      .finally(update);
  }

  function snippetFor(blocks, terms) {
    let best, score = 0;
    for (const block of blocks) {
      const count = terms.filter(term => block.key.includes(term)).length;
      if (count > score) { best = block; score = count; }
      if (count === terms.length) break;
    }
    if (!best) return '';
    const chars = Array.from(best.text);
    if (chars.length <= 150) return best.text;
    const target = Math.min(...terms.map(term => best.key.indexOf(term)).filter(i => i >= 0));
    let lo = 0, hi = chars.length;
    while (lo < hi) {
      const mid = (lo + hi) >>> 1;
      if (normalize(chars.slice(0, mid).join('')).length < target) lo = mid + 1; else hi = mid;
    }
    const start = Math.max(0, lo - 35), stop = Math.min(chars.length, start + 150);
    return (start ? '…' : '') + chars.slice(start, stop).join('').trim() + (stop < chars.length ? '…' : '');
  }

  function highlight(el, text, terms) {
    const chars = Array.from(text);
    let folded = '';
    const map = [];
    chars.forEach((c, i) => { const f = fold(c); for (let k = 0; k < f.length; k++) map.push(i); folded += f; });
    const marks = new Array(chars.length).fill(false);
    for (const t of terms) {
      let pos = folded.indexOf(t);
      while (pos >= 0) { for (let k = pos; k < pos + t.length; k++) marks[map[k]] = true; pos = folded.indexOf(t, pos + t.length); }
    }
    let buf = '', on = false;
    const flush = () => {
      if (!buf) return;
      if (on) { const m = document.createElement('mark'); m.textContent = buf; el.append(m); } else el.append(buf);
      buf = '';
    };
    chars.forEach((c, i) => { if (marks[i] !== on) { flush(); on = marks[i]; } buf += c; });
    flush();
  }

  function row(e, terms) {
    const li = document.createElement('li');
    const a = document.createElement('a');
    a.href = e.url;
    highlight(a, e.title, terms);
    li.append(a);
    const snip = snippetFor(e.blocks, terms);
    if (snip) { const p = document.createElement('p'); p.className = 'hub-search-snippet'; highlight(p, snip, terms); li.append(p); }
    return li;
  }

  function update() {
    clearTimeout(timer);
    const terms = [...new Set(normalize(input.value).split(' ').filter(Boolean))];
    list.replaceChildren();
    if (!terms.length) { out.hidden = true; hide.forEach(el => { el.hidden = false; }); status.textContent = ''; return; }
    out.hidden = false; hide.forEach(el => { el.hidden = true; });
    if (!data) { status.textContent = failed ? '검색 자료를 불러오지 못했습니다.' : '불러오는 중…'; return; }
    const matches = [];
    for (const e of data) {
      const inTitle = terms.every(t => e.tkey.includes(t));
      if (!inTitle && !terms.every(t => e.tkey.includes(t) || e.bkey.includes(t))) continue;
      matches.push({ e, inTitle });
    }
    matches.sort((a, b) => Number(b.inTitle) - Number(a.inTitle));
    const frag = document.createDocumentFragment();
    for (const key of sections) {
      const group = matches.filter(m => m.e.section === key);
      if (!group.length) continue;
      if (sections.length > 1) {
        const h = document.createElement('h2');
        h.className = 'hub-search-group';
        h.textContent = (names[key] || key) + ' (' + group.length + ')';
        frag.append(h);
      }
      const ol = document.createElement('ol');
      ol.className = 'hub-search-results';
      group.forEach(m => ol.append(row(m.e, terms)));
      frag.append(ol);
    }
    list.append(frag);
    status.textContent = matches.length ? '검색 결과 ' + matches.length + '개' : '일치하는 자료가 없습니다.';
  }

  function setOpen(open) {
    input.hidden = !open;
    toggle.setAttribute('aria-expanded', String(open));
    toggle.setAttribute('aria-label', open ? '검색 닫기' : '검색 열기');
    if (open) { input.focus(); load(); }
    else { input.value = ''; update(); toggle.focus(); }
  }
  ['pointerenter', 'touchstart', 'focus'].forEach(type => toggle.addEventListener(type, load, { once: true, passive: true }));
  toggle.addEventListener('click', () => setOpen(input.hidden));
  input.addEventListener('input', () => { clearTimeout(timer); timer = setTimeout(update, 70); });
  input.addEventListener('keydown', ev => { if (ev.key === 'Escape') { ev.preventDefault(); setOpen(false); } });
})();

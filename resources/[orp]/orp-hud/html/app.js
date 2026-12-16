(() => {
  const $ = (id) => document.getElementById(id);
  const money = new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD', maximumFractionDigits: 0 });
  const LABEL = { cash: 'cash', bank: 'bank', black: 'black' };
  const BIOMES = { pine_forest: 'Pine Forest', burnt_forest: 'Burnt Forest', desert: 'Desert', snow: 'Snow', wasteland: 'Wasteland' };
  const current = { cash: null, bank: null, black: null };
  const flash = {};
  const cfg = { vitals: false, compass: false, money: true, temperature: true, clock: 24, unit: 'C', low: 0.25 };
  const show = { hud: true, money: false };

  function layout() {
    $('root').hidden = !show.hud;
    $('hud').hidden = !(cfg.money && show.money);
    $('vitals').hidden = !(cfg.vitals && show.vitals);
    $('compass').hidden = !(cfg.compass && show.compass);
  }

  /* Money and job */
  function setValue(account, value) {
    const node = $(account);
    if (!node || typeof value !== 'number') return;
    const before = current[account];
    current[account] = value;
    node.textContent = money.format(value);
    if (account === 'black') $('row-black').hidden = value <= 0;
    if (before === null || before === value) return;
    node.classList.remove('up', 'down');
    node.classList.add(value > before ? 'up' : 'down');
    clearTimeout(flash[account]);
    flash[account] = setTimeout(() => node.classList.remove('up', 'down'), 1600);
  }

  function delta(account, amount) {
    if (!amount) return;
    const box = $('deltas');
    const d = document.createElement('div');
    d.className = `delta ${amount > 0 ? 'up' : 'down'}`;
    d.textContent = `${amount > 0 ? '+' : '−'}${money.format(Math.abs(amount))} ${LABEL[account] || ''}`.trim();
    box.prepend(d);
    while (box.children.length > 4) box.lastElementChild.remove();
    setTimeout(() => d.remove(), 3300);
  }

  function update(m) {
    if (m.job !== undefined) $('job').textContent = [m.job, m.grade].filter(Boolean).join(' · ') || 'Unemployed';
    if (m.duty !== undefined) {
      $('duty').hidden = m.duty !== true && m.duty !== false;
      $('duty').classList.toggle('on', m.duty === true);
      $('duty').title = m.duty ? 'On duty' : 'Off duty';
    }
    for (const k of ['cash', 'bank', 'black']) if (m[k] !== undefined) setValue(k, m[k]);
  }

  /* Vitals */
  function stats(s) {
    if (!s || typeof s !== 'object') return;
    for (const node of document.querySelectorAll('.vital')) {
      const key = node.dataset.stat;
      const value = Number(s[key]);
      if (!Number.isFinite(value)) continue;
      const max = Number(s['max' + key[0].toUpperCase() + key.slice(1)]) || 100;
      const share = Math.max(0, Math.min(1, value / max));
      node.querySelector('.bar i').style.setProperty('--fill', `${(share * 100).toFixed(1)}%`);
      node.querySelector('.num').textContent = Math.round(value);
      node.classList.toggle('low', share < cfg.low);
    }
    if (s.temperature !== undefined) temperature(s.temperature);
    show.vitals = true;
    layout();
  }

  /* Compass */
  const DEG = 3.4;
  let unwrapped = null;
  function buildStrip() {
    const names = { 0: 'N', 45: 'NE', 90: 'E', 135: 'SE', 180: 'S', 225: 'SW', 270: 'W', 315: 'NW' };
    const strip = $('strip');
    const parts = [];
    for (let a = -540; a <= 540; a += 15) {
      const n = ((a % 360) + 360) % 360;
      const x = (a * DEG).toFixed(1);
      if (names[n] !== undefined) {
        const cls = ['lbl', n % 90 === 0 ? 'card' : '', n === 0 ? 'north' : ''].filter(Boolean).join(' ');
        parts.push(`<span class="${cls}" style="left:${x}px">${names[n]}</span>`);
      } else {
        parts.push(`<span class="tick${n % 45 === 0 ? ' mid' : ''}" style="left:${x}px"></span>`);
      }
    }
    strip.innerHTML = parts.join('');
    const px = parseFloat(getComputedStyle(document.documentElement).fontSize) || 14;
    strip.dataset.scale = String(px / 14);
  }

  function heading(h) {
    if (!Number.isFinite(h)) return;
    h = ((h % 360) + 360) % 360;
    if (unwrapped === null) unwrapped = h;
    else {
      let d = h - (((unwrapped % 360) + 360) % 360);
      if (d > 180) d -= 360;
      if (d < -180) d += 360;
      unwrapped += d;
      if (Math.abs(unwrapped) > 360) {
        const strip = $('strip');
        strip.style.transition = 'none';
        unwrapped = h;
        strip.style.transform = `translateX(${(-unwrapped * DEG).toFixed(1)}px)`;
        void strip.offsetWidth;
        strip.style.transition = '';
        return;
      }
    }
    $('strip').style.transform = `translateX(${(-unwrapped * DEG).toFixed(1)}px)`;
  }

  function clock(day, hour, minute) {
    if (!Number.isFinite(hour)) return '';
    const mm = String(minute || 0).padStart(2, '0');
    let t;
    if (cfg.clock === 12) t = `${((hour + 11) % 12) + 1}:${mm} ${hour < 12 ? 'AM' : 'PM'}`;
    else t = `${String(hour).padStart(2, '0')}:${mm}`;
    return Number.isFinite(day) ? `Day ${day} · ${t}` : t;
  }

  function temperature(f) {
    const node = $('temp');
    if (!cfg.temperature || !Number.isFinite(Number(f))) { node.hidden = true; return; }
    f = Number(f);
    const v = cfg.unit === 'F' ? f : (f - 32) * 5 / 9;
    node.textContent = `${Math.round(v)}°${cfg.unit === 'F' ? 'F' : 'C'}`;
    node.classList.toggle('cold', f < 45);
    node.classList.toggle('hot', f > 95);
    node.hidden = false;
  }

  function location(l) {
    if (!l || typeof l !== 'object') return;
    heading(Number(l.heading));
    const biome = BIOMES[l.biome] || l.biome || '';
    $('place').textContent = [l.town, biome].filter(Boolean).join(' · ') || 'Wilderness';
    $('clock').textContent = clock(Number(l.day), Number(l.hour), Number(l.minute));
    show.compass = true;
    layout();
  }

  function config(m) {
    for (const k of Object.keys(cfg)) if (m[k] !== undefined) cfg[k] = m[k];
    document.body.classList.toggle('vanilla', m.hideVanilla === false);
    layout();
  }

  function onMessage(m) {
    if (!m || typeof m !== 'object') return;
    switch (m.action) {
      case 'config': config(m); break;
      case 'hud': update(m); show.money = true; layout(); break;
      case 'money': delta(m.account, m.delta); setValue(m.account, m.balance); break;
      case 'stats': stats(m.stats); break;
      case 'location': location(m.location); break;
      case 'show': show.hud = true; layout(); break;
      case 'hide': show.hud = false; layout(); break;
    }
  }

  buildStrip();
  layout();
  window.addEventListener('message', (e) => onMessage(e.data));
  window.ORP_HUD = { onMessage };
  if (typeof GetParentResourceName === 'function') {
    fetch(`https://${GetParentResourceName()}/ready`, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: '{}' }).catch(() => {});
  }
})();

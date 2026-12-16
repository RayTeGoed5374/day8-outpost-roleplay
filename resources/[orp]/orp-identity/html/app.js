(() => {
  const $ = (id) => document.getElementById(id);
  const el = (tag, attrs = {}, ...kids) => {
    const n = document.createElement(tag);
    for (const [k, v] of Object.entries(attrs)) {
      if (v === undefined || v === null || v === false) continue;
      if (k === 'class') n.className = v;
      else if (k === 'text') n.textContent = v;
      else if (k.startsWith('on')) n.addEventListener(k.slice(2), v);
      else n.setAttribute(k, v === true ? '' : v);
    }
    for (const kid of kids.flat()) if (kid !== null && kid !== undefined) n.append(kid);
    return n;
  };

  const resource = typeof GetParentResourceName === 'function' ? GetParentResourceName() : null;
  const preview = !resource;

  const money = new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD', maximumFractionDigits: 0 });
  const MONTHS = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
  const STEPS = [
    { id: 'identity', label: 'Identity' },
    { id: 'appearance', label: 'Appearance' },
    { id: 'body', label: 'Body' },
    { id: 'clothing', label: 'Clothing' },
    { id: 'review', label: 'Review' },
  ];

  const state = {
    server: '', maxSlots: 3, slots: [], selected: null,
    options: null, rules: { nameMin: 2, nameMax: 20, minAge: 18, maxAge: 90, year: new Date().getFullYear() },
    view: 'select', step: 0, reached: 0, draft: null, busy: false,
  };

  async function post(name, data = {}) {
    if (preview) return (window.ORP_PREVIEW && window.ORP_PREVIEW.reply(name, data, state)) || { ok: true };
    try {
      const r = await fetch(`https://${resource}/${name}`, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(data) });
      return r.ok ? await r.json().catch(() => ({ ok: true })) : { ok: false, error: 'No answer from the server.' };
    } catch {
      return { ok: false, error: 'No answer from the server.' };
    }
  }

  let lookTimer = null;
  function sendLook() {
    clearTimeout(lookTimer);
    lookTimer = setTimeout(() => {
      const d = state.draft;
      if (d) post('preview', { male: d.male, appearance: d.appearance, body: d.body, clothing: d.clothing });
    }, 120);
  }

  function initials(name) {
    return (name || '?').split(/\s+/).filter(Boolean).slice(0, 2).map((p) => p[0].toUpperCase()).join('');
  }

  function ago(unix) {
    if (!unix) return 'Never played';
    const s = Math.max(0, Date.now() / 1000 - unix);
    if (s < 3600) return `Played ${Math.max(1, Math.round(s / 60))} min ago`;
    if (s < 86400) return `Played ${Math.round(s / 3600)} h ago`;
    if (s < 172800) return 'Played yesterday';
    if (s < 30 * 86400) return `Played ${Math.round(s / 86400)} days ago`;
    const d = new Date(unix * 1000);
    return `Played ${d.getDate()} ${MONTHS[d.getMonth()].slice(0, 3)} ${d.getFullYear()}`;
  }

  function playtime(min) {
    if (!min) return '';
    return min < 60 ? `${min} min played` : `${Math.round(min / 60)} h played`;
  }

  const trashIcon = () => {
    const ns = 'http://www.w3.org/2000/svg';
    const svg = document.createElementNS(ns, 'svg');
    svg.setAttribute('viewBox', '0 0 24 24');
    svg.setAttribute('fill', 'none');
    svg.setAttribute('stroke', 'currentColor');
    svg.setAttribute('stroke-width', '2');
    svg.setAttribute('stroke-linecap', 'round');
    svg.setAttribute('stroke-linejoin', 'round');
    for (const d of ['M3 6h18', 'M8 6V4h8v2', 'M19 6l-1 14H6L5 6', 'M10 11v6', 'M14 11v6']) {
      const p = document.createElementNS(ns, 'path');
      p.setAttribute('d', d);
      svg.append(p);
    }
    return svg;
  };

  function renderSlots() {
    const box = $('slots');
    box.replaceChildren();
    for (let i = 1; i <= state.maxSlots; i++) {
      const c = state.slots.find((s) => s.slot === i && !s.empty);
      if (!c) {
        box.append(el('button', { class: 'slot empty', 'data-slot': i, onclick: () => startCreate(i) },
          el('div', { class: 'avatar', 'aria-hidden': 'true', text: '+' }),
          el('div', { class: 'slot-main' },
            el('div', { class: 'slot-name', text: 'New character' }),
            el('div', { class: 'slot-job', text: `Slot ${i} is free` }))));
        continue;
      }
      const pressed = state.selected === i;
      const job = [c.job, c.grade].filter(Boolean).join(' · ');
      const meta = [ago(c.lastPlayed), playtime(c.playtime)].filter(Boolean).join(' · ');
      box.append(el('div', {
        class: 'slot', role: 'button', tabindex: '0', 'data-slot': i, 'aria-pressed': String(pressed),
        onclick: () => select(i),
        ondblclick: () => { select(i); play(); },
        onkeydown: (e) => { if (e.key === 'Enter') { select(i); play(); } else if (e.key === ' ') { e.preventDefault(); select(i); } },
      },
        el('div', { class: 'avatar', 'aria-hidden': 'true', text: initials(c.name) }),
        el('div', { class: 'slot-main' },
          el('div', { class: 'slot-name', text: c.name }),
          el('div', { class: 'slot-job', text: job || 'Unemployed' }),
          el('div', { class: 'slot-stats' },
            el('div', { class: 'stat' }, el('b', { text: money.format(c.cash || 0) }), el('span', { text: 'Cash' })),
            el('div', { class: 'stat' }, el('b', { text: money.format(c.bank || 0) }), el('span', { text: 'Bank' }))),
          meta ? el('div', { class: 'slot-meta', text: meta }) : null),
        el('button', {
          class: 'orp-btn orp-btn-ghost slot-delete', title: 'Delete character', 'aria-label': `Delete ${c.name}`,
          onclick: (e) => { e.stopPropagation(); confirmDelete(c); },
        }, trashIcon())));
    }
    $('play').disabled = !state.selected || state.busy;
    const sel = state.slots.find((s) => s.slot === state.selected && !s.empty);
    $('play').textContent = sel ? `Play as ${sel.name.split(' ')[0]}` : 'Play';
  }

  function select(slot) {
    if (state.selected === slot) return;
    state.selected = slot;
    renderSlots();
    post('selectSlot', { slot });
    const node = document.querySelector(`.slot[data-slot="${slot}"]`);
    if (node) node.focus();
  }

  async function play() {
    if (!state.selected || state.busy) return;
    state.busy = true;
    renderSlots();
    const r = await post('play', { slot: state.selected });
    state.busy = false;
    if (r && r.ok === false) { showSelectError(r.error); renderSlots(); }
  }

  function showSelectError(msg) {
    $('subtitle').textContent = msg || 'Something went wrong.';
    $('subtitle').style.color = 'var(--orp-danger)';
    setTimeout(() => { $('subtitle').style.color = ''; setHeader(); }, 4000);
  }

  function confirmDelete(c) {
    const frag = $('tpl-modal').content.cloneNode(true);
    const root = frag.firstElementChild;
    frag.getElementById('modal-title').textContent = `Delete ${c.name}?`;
    frag.getElementById('modal-text').textContent = 'This removes the character for good: money, job, items, homes and vehicles. It cannot be undone.';
    frag.getElementById('modal-label').textContent = `Type ${c.name} to confirm`;
    const input = frag.getElementById('modal-input');
    const ok = frag.getElementById('modal-ok');
    ok.textContent = 'Delete';
    const close = () => { root.remove(); document.removeEventListener('keydown', onKey); };
    const onKey = (e) => { if (e.key === 'Escape') close(); };
    input.addEventListener('input', () => { ok.disabled = input.value.trim().toLowerCase() !== c.name.toLowerCase(); });
    input.addEventListener('keydown', (e) => { if (e.key === 'Enter' && !ok.disabled) ok.click(); });
    frag.getElementById('modal-cancel').addEventListener('click', close);
    root.addEventListener('mousedown', (e) => { if (e.target === root) close(); });
    ok.addEventListener('click', async () => {
      ok.disabled = true;
      const r = await post('delete', { slot: c.slot });
      if (r && r.ok === false) { ok.disabled = false; root.querySelector('#modal-text').textContent = r.error || 'Not deleted.'; return; }
      close();
      state.slots = state.slots.filter((s) => s.slot !== c.slot);
      if (state.selected === c.slot) state.selected = null;
      renderSlots();
    });
    document.addEventListener('keydown', onKey);
    document.body.append(frag);
    input.focus();
  }

  function setHeader() {
    $('server').textContent = state.server || 'Outpost Roleplay';
    if (state.view === 'select') {
      $('title').textContent = 'Choose your character';
      $('subtitle').textContent = state.slots.some((s) => !s.empty) ? 'Pick a character to play, or create a new one.' : 'Create your first character to start.';
    } else {
      $('title').textContent = 'New character';
      $('subtitle').textContent = `Slot ${state.draft.slot} · ${STEPS[state.step].label}`;
    }
  }

  function show(view) {
    state.view = view;
    $('view-select').hidden = view !== 'select';
    $('view-create').hidden = view !== 'create';
    $('stage-hint').hidden = view !== 'create';
    setHeader();
  }

  function first(list, fallback) { return list && list.length ? list[0].id ?? list[0] : fallback; }

  function startCreate(slot) {
    const o = state.options;
    state.draft = {
      slot,
      firstname: '', lastname: '', day: '', month: '', year: '',
      male: true,
      appearance: {
        race: first(o.races), variant: 1, eyeColor: first(o.eyeColors), hair: first(o.hair),
        hairColor: first(o.hairColors), mustache: 0, chops: 0, beard: 0,
      },
      body: { weight: 0, height: 0, muscle: 0 },
      clothing: { head: '', body: '', hands: '', feet: '' },
    };
    state.step = 0;
    state.reached = 0;
    state.selected = null;
    show('create');
    renderStep();
    sendLook();
    post('creating', { slot });
  }

  function renderSteps() {
    const box = $('steps');
    box.replaceChildren();
    STEPS.forEach((s, i) => {
      const cls = i === state.step ? 'current' : i < state.step || i <= state.reached ? 'done' : '';
      box.append(el('li', { class: cls },
        el('button', { text: `${i + 1}. ${s.label}`, disabled: i > state.reached, 'aria-current': i === state.step ? 'step' : null, onclick: () => goStep(i) })));
    });
  }

  function goStep(i) {
    if (i === state.step) return;
    if (i > state.step && !validateStep()) return;
    state.step = i;
    renderStep();
  }

  function field(label, control, hint, id) {
    return el('div', { class: 'field' },
      label ? el('label', { class: 'orp-label', for: id, text: label }) : null,
      control,
      hint ? el('div', { class: 'orp-hint swatch-name', text: hint }) : null);
  }

  function segmented(values, current, onPick, labelOf = (v) => v) {
    const box = el('div', { class: 'orp-segmented', role: 'group' });
    for (const v of values) {
      box.append(el('button', {
        type: 'button', 'aria-pressed': String(v === current), text: labelOf(v),
        onclick: () => { onPick(v); renderStep(); },
      }));
    }
    return box;
  }

  function swatches(list, current, onPick) {
    const box = el('div', { class: 'orp-swatches', role: 'group' });
    for (const s of list) {
      box.append(el('button', {
        type: 'button', class: 'orp-swatch', 'aria-pressed': String(s.id === current), 'aria-label': s.label, title: s.label,
        style: `background:${s.color}`, onclick: () => { onPick(s.id); renderStep(); },
      }));
    }
    return box;
  }

  function chips(list, current, onPick) {
    const box = el('div', { class: 'orp-chips', role: 'group' });
    for (const c of list) {
      box.append(el('button', {
        type: 'button', class: 'orp-chip', 'aria-pressed': String(c.id === current), text: c.label,
        onclick: () => { onPick(c.id); renderStep(); },
      }));
    }
    return box;
  }

  function slider(label, value, lowText, highText, onInput, id) {
    const pct = (v) => `${(v + 100) / 2}%`;
    const out = el('output', { text: value > 0 ? `+${value}` : String(value) });
    const input = el('input', { class: 'orp-range', type: 'range', min: '-100', max: '100', step: '5', value: String(value), id, style: `--fill:${pct(value)}` });
    input.addEventListener('input', () => {
      const v = Number(input.value);
      input.style.setProperty('--fill', pct(v));
      out.textContent = v > 0 ? `+${v}` : String(v);
      onInput(v);
      sendLook();
    });
    return el('div', { class: 'field' },
      el('div', { class: 'range-head' }, el('label', { class: 'orp-label', for: id, text: label }), out),
      input,
      el('div', { class: 'range-ends orp-hint' }, el('span', { text: lowText }), el('span', { text: highText })));
  }

  function labelOf(list, id) { const f = (list || []).find((x) => x.id === id); return f ? f.label : '—'; }

  const errors = {};

  function checkName(v) {
    const r = state.rules;
    const s = v.trim();
    if (!s) return 'Required';
    if (s.length < r.nameMin || s.length > r.nameMax) return `${r.nameMin} to ${r.nameMax} letters`;
    if (!/^[A-Za-zÀ-ÖØ-öø-ÿ]+([-' ][A-Za-zÀ-ÖØ-öø-ÿ]+)*$/.test(s)) return 'Letters only (a hyphen or apostrophe is fine)';
    return '';
  }

  function checkDob(d) {
    const r = state.rules;
    if (!d.day || !d.month || !d.year) return 'Pick a full date';
    const day = Number(d.day), month = Number(d.month), year = Number(d.year);
    const date = new Date(Date.UTC(year, month - 1, day));
    if (date.getUTCMonth() !== month - 1) return `${MONTHS[month - 1]} ${year} has no day ${day}`;
    const age = r.year - year;
    if (age < r.minAge || age > r.maxAge) return `Age must be ${r.minAge} to ${r.maxAge}`;
    return '';
  }

  function validateStep() {
    const d = state.draft;
    if (STEPS[state.step].id !== 'identity') return true;
    errors.firstname = checkName(d.firstname);
    errors.lastname = checkName(d.lastname);
    errors.dob = checkDob(d);
    const ok = !errors.firstname && !errors.lastname && !errors.dob;
    if (!ok) renderStep();
    return ok;
  }

  function textField(key, label, placeholder) {
    const d = state.draft;
    const input = el('input', {
      class: `orp-input${errors[key] ? ' is-invalid' : ''}`, id: `f-${key}`, value: d[key], placeholder,
      maxlength: String(state.rules.nameMax), autocomplete: 'off', spellcheck: 'false',
    });
    const err = el('div', { class: 'orp-error', text: errors[key] || '' });
    input.addEventListener('input', () => {
      d[key] = input.value;
      if (errors[key]) { errors[key] = checkName(input.value); err.textContent = errors[key]; input.classList.toggle('is-invalid', !!errors[key]); }
    });
    input.addEventListener('keydown', (e) => { if (e.key === 'Enter') next(); });
    return el('div', { class: 'field' }, el('label', { class: 'orp-label', for: `f-${key}`, text: label }), input, err);
  }

  function dropdown(id, values, current, placeholder, onPick) {
    const s = el('select', { class: `orp-select${errors.dob ? ' is-invalid' : ''}`, id, 'aria-label': placeholder });
    s.append(el('option', { value: '', text: placeholder, disabled: true, selected: !current }));
    for (const v of values) s.append(el('option', { value: String(v.value), text: v.label, selected: String(v.value) === String(current) }));
    s.addEventListener('change', () => { onPick(s.value); if (errors.dob) { errors.dob = ''; renderStep(); } });
    return s;
  }

  const views = {
    identity() {
      const d = state.draft, r = state.rules;
      const days = Array.from({ length: 31 }, (_, i) => ({ value: i + 1, label: String(i + 1) }));
      const months = MONTHS.map((m, i) => ({ value: i + 1, label: m }));
      const years = [];
      for (let y = r.year - r.minAge; y >= r.year - r.maxAge; y--) years.push({ value: y, label: String(y) });
      return [
        el('div', { class: 'field-row' }, textField('firstname', 'First name', 'Mia'), textField('lastname', 'Last name', 'Kowalski')),
        el('div', { class: 'field' },
          el('label', { class: 'orp-label', for: 'f-day', text: 'Date of birth' }),
          el('div', { class: 'field-row three' },
            dropdown('f-day', days, d.day, 'Day', (v) => { d.day = v; }),
            dropdown('f-month', months, d.month, 'Month', (v) => { d.month = v; }),
            dropdown('f-year', years, d.year, 'Year', (v) => { d.year = v; })),
          el('div', { class: 'orp-error', text: errors.dob || '' })),
        field('Body type', segmented([true, false], d.male, (v) => {
          d.male = v;
          if (!v) { d.appearance.mustache = 0; d.appearance.chops = 0; d.appearance.beard = 0; }
          sendLook();
        }, (v) => (v ? 'Male' : 'Female'))),
        el('div', { class: 'review-note', text: 'Your name and date of birth stay with this character. Choose them the way you want to be known in the city.' }),
      ];
    },
    appearance() {
      const d = state.draft, a = d.appearance, o = state.options;
      const set = (k) => (v) => { a[k] = v; sendLook(); };
      const facial = (key, label, list) => field(label, segmented(list, a[key], set(key), (v) => (v ? `Style ${list.filter(Boolean).indexOf(v) + 1}` : 'None')));
      return [
        field('Skin', swatches(o.races, a.race, set('race')), labelOf(o.races, a.race)),
        field('Face', segmented(o.variants, a.variant, set('variant'), (v) => `Face ${v}`)),
        field('Eyes', swatches(o.eyeColors, a.eyeColor, set('eyeColor')), labelOf(o.eyeColors, a.eyeColor)),
        field('Hair', chips(o.hair, a.hair, set('hair'))),
        field('Hair colour', swatches(o.hairColors, a.hairColor, set('hairColor')), labelOf(o.hairColors, a.hairColor)),
        d.male ? facial('mustache', 'Mustache', o.mustache) : null,
        d.male ? facial('chops', 'Sideburns', o.chops) : null,
        d.male ? facial('beard', 'Beard', o.beard) : null,
      ];
    },
    body() {
      const b = state.draft.body;
      return [
        slider('Weight', b.weight, 'Slim', 'Heavy', (v) => { b.weight = v; }, 'f-weight'),
        slider('Height', b.height, 'Shorter', 'Taller', (v) => { b.height = v; }, 'f-height'),
        slider('Build', b.muscle, 'Lean', 'Strong', (v) => { b.muscle = v; }, 'f-muscle'),
        el('div', { class: 'review-note', text: 'Your body changes with how you live in the city: what you eat and how much you move.' }),
      ];
    },
    clothing() {
      const c = state.draft.clothing, o = state.options.outfits || {};
      const part = (key, label) => {
        const list = [{ id: '', label: 'Standard' }, ...(o[key] || [])];
        return field(label, chips(list, c[key], (v) => { c[key] = v; sendLook(); }));
      };
      return [part('head', 'Head'), part('body', 'Body'), part('hands', 'Hands'), part('feet', 'Feet')];
    },
    review() {
      const d = state.draft, a = d.appearance, o = state.options, b = d.body;
      const dob = d.year ? `${d.day} ${MONTHS[d.month - 1]} ${d.year}` : '—';
      const shape = (v, lo, hi) => (v === 0 ? 'Average' : v < 0 ? `${lo} ${-v}` : `${hi} ${v}`);
      const rows = [
        ['Name', `${d.firstname.trim()} ${d.lastname.trim()}`],
        ['Date of birth', dob],
        ['Body type', d.male ? 'Male' : 'Female'],
        ['Skin', labelOf(o.races, a.race)],
        ['Face', `Face ${a.variant}`],
        ['Eyes', labelOf(o.eyeColors, a.eyeColor)],
        ['Hair', `${labelOf(o.hair, a.hair)}, ${labelOf(o.hairColors, a.hairColor).toLowerCase()}`],
        ['Weight', shape(b.weight, 'Slim', 'Heavy')],
        ['Height', shape(b.height, 'Shorter', 'Taller')],
        ['Build', shape(b.muscle, 'Lean', 'Strong')],
        ['Clothing', ['head', 'body', 'hands', 'feet'].map((k) => labelOf(o.outfits && o.outfits[k], d.clothing[k])).filter((l) => l !== '—').join(', ') || 'Standard'],
      ];
      return [
        el('dl', { class: 'review' }, rows.flatMap(([k, v]) => [el('dt', { text: k }), el('dd', { text: v })])),
        el('div', { class: 'review-note', text: 'You start with the city\'s starting money, no job and a few basics. The job centre is the place to begin.' }),
      ];
    },
  };

  function renderStep() {
    renderSteps();
    const body = $('step-body');
    const keepScroll = body.scrollTop;
    body.replaceChildren(...views[STEPS[state.step].id]().filter(Boolean));
    body.scrollTop = STEPS[state.step].id === body.dataset.step ? keepScroll : 0;
    body.dataset.step = STEPS[state.step].id;
    $('back').textContent = state.step === 0 ? 'Cancel' : 'Back';
    $('next').textContent = state.step === STEPS.length - 1 ? 'Create character' : 'Next';
    $('next').disabled = state.busy;
    $('create-error').textContent = '';
    setHeader();
  }

  async function next() {
    if (state.busy || !validateStep()) return;
    if (state.step < STEPS.length - 1) {
      state.step++;
      state.reached = Math.max(state.reached, state.step);
      renderStep();
      return;
    }
    const d = state.draft;
    state.busy = true;
    renderStep();
    const r = await post('create', {
      slot: d.slot, firstname: d.firstname.trim(), lastname: d.lastname.trim(),
      dob: `${d.year}-${String(d.month).padStart(2, '0')}-${String(d.day).padStart(2, '0')}`,
      male: d.male, appearance: d.appearance, body: d.body, clothing: d.clothing,
    });
    state.busy = false;
    if (r && r.ok === false) {
      if (r.field === 'name' || r.field === 'dob') {
        state.step = 0;
        if (r.field === 'name') errors.firstname = r.error; else errors.dob = r.error;
        renderStep();
      } else {
        renderStep();
        $('create-error').textContent = r.error || 'Not created.';
      }
    }
  }

  function back() {
    if (state.busy) return;
    if (state.step > 0) { state.step--; renderStep(); return; }
    state.draft = null;
    for (const k of Object.keys(errors)) delete errors[k];
    show('select');
    renderSlots();
    post('cancelCreate', {});
  }

  const list = (v) => (Array.isArray(v) ? v : v && typeof v === 'object' ? Object.values(v) : []);

  function open(m) {
    state.server = m.server || state.server;
    state.maxSlots = m.maxSlots || 3;
    state.slots = list(m.slots);
    if (m.options) {
      for (const k of Object.keys(m.options)) if (k !== 'outfits') m.options[k] = list(m.options[k]);
      if (m.options.outfits) for (const k of Object.keys(m.options.outfits)) m.options.outfits[k] = list(m.options.outfits[k]);
    }
    state.options = m.options || state.options;
    Object.assign(state.rules, m.rules || {});
    const playable = state.slots.filter((s) => !s.empty);
    state.selected = m.selected ?? (playable.length ? playable.sort((a, b) => (b.lastPlayed || 0) - (a.lastPlayed || 0))[0].slot : null);
    $('app').hidden = false;
    show('select');
    renderSlots();
    requestAnimationFrame(() => requestAnimationFrame(() => post('shown', {})));
    if (m.create) { startCreate(m.create); return; }
    if (state.selected) post('selectSlot', { slot: state.selected });
  }

  function onMessage(m) {
    if (!m || typeof m !== 'object') return;
    if (m.action === 'open') open(m);
    else if (m.action === 'close') { $('app').hidden = true; document.querySelector('.orp-modal-backdrop')?.remove(); }
    else if (m.action === 'slots') { state.slots = list(m.slots); if (state.view === 'select') renderSlots(); }
    else if (m.action === 'error') { if (state.view === 'create') $('create-error').textContent = m.message || ''; else showSelectError(m.message); }
  }

  window.addEventListener('message', (e) => onMessage(e.data));
  $('play').addEventListener('click', play);
  $('next').addEventListener('click', next);
  $('back').addEventListener('click', back);
  document.addEventListener('keydown', (e) => {
    if (e.key === 'Escape' && !$('app').hidden && !document.querySelector('.orp-modal-backdrop')) {
      e.preventDefault();
      post('escape', {});
      return;
    }
    if (state.view !== 'select' || document.querySelector('.orp-modal-backdrop')) return;
    if (e.key !== 'ArrowDown' && e.key !== 'ArrowUp') return;
    const filled = state.slots.filter((s) => !s.empty).map((s) => s.slot).sort();
    if (!filled.length) return;
    e.preventDefault();
    const i = filled.indexOf(state.selected);
    select(filled[(i + (e.key === 'ArrowDown' ? 1 : filled.length - 1)) % filled.length] ?? filled[0]);
  });

  let drag = null;
  const stage = $('stage');
  stage.addEventListener('pointerdown', (e) => { drag = e.clientX; stage.setPointerCapture(e.pointerId); $('stage-hint').hidden = true; });
  stage.addEventListener('pointermove', (e) => {
    if (drag === null) return;
    const dx = e.clientX - drag;
    if (Math.abs(dx) < 3) return;
    drag = e.clientX;
    post('rotate', { delta: dx * 0.6 });
  });
  stage.addEventListener('pointerup', () => { drag = null; });
  stage.addEventListener('wheel', (e) => post('zoom', { delta: Math.sign(e.deltaY) }), { passive: true });

  window.ORP_CHARACTERS = { open, startCreate, onMessage };
  if (!preview) post('ready', {});
})();

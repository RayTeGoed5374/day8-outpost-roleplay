(() => {
  const $ = (id) => document.getElementById(id);
  const money = new Intl.NumberFormat('en-US', { style: 'currency', currency: 'USD', maximumFractionDigits: 0 });
  const LABEL = { cash: 'cash', bank: 'bank', black: 'black' };
  const current = { cash: null, bank: null, black: null };
  const flash = {};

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

  function onMessage(m) {
    if (!m || typeof m !== 'object') return;
    if (m.action === 'hud') { update(m); $('hud').hidden = false; }
    else if (m.action === 'money') { delta(m.account, m.delta); setValue(m.account, m.balance); }
    else if (m.action === 'show') $('hud').hidden = false;
    else if (m.action === 'hide') $('hud').hidden = true;
  }

  window.addEventListener('message', (e) => onMessage(e.data));
  window.ORP_HUD = { onMessage };
  if (typeof GetParentResourceName === 'function') {
    fetch(`https://${GetParentResourceName()}/ready`, { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: '{}' }).catch(() => {});
  }
})();

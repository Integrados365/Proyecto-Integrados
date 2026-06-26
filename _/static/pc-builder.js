/* ============================================================
   SVG ICONS — hardware real
   ============================================================ */
const S = 'stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"';
const SVG_ICONS = {
  cpu:         `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" ${S}><rect width="14" height="14" x="5" y="5" rx="2"/><rect width="7" height="7" x="8.5" y="8.5"/><path d="M9 2v3M15 2v3M9 19v3M15 19v3M2 9h3M2 15h3M19 9h3M19 15h3"/></svg>`,
  motherboard: `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" ${S}><rect width="18" height="18" x="3" y="3" rx="2"/><path d="M11 9h4a2 2 0 0 0 2-2V3"/><circle cx="9" cy="9" r="2"/><path d="M7 21v-4a2 2 0 0 1 2-2h4"/><circle cx="15" cy="15" r="2"/></svg>`,
  ram:         `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" ${S}><rect width="20" height="8" x="2" y="11" rx="2"/><path d="M6 19v-3M10 19v-3M14 19v-3M18 19v-3M8 11V9M12 11V9M16 11V9"/></svg>`,
  gpu:         `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" ${S}><rect width="18" height="11" x="2" y="6" rx="2"/><circle cx="8" cy="11.5" r="2"/><circle cx="15" cy="11.5" r="2"/><path d="M20 10h2M20 14h2"/><path d="M6 17v2h12v-2"/></svg>`,
  storage:     `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" ${S}><line x1="22" x2="2" y1="12" y2="12"/><path d="M5.45 5.11 2 12v6a2 2 0 0 0 2 2h16a2 2 0 0 0 2-2v-6l-3.45-6.89A2 2 0 0 0 16.76 4H7.24a2 2 0 0 0-1.79 1.11z"/><line x1="6" x2="6.01" y1="16" y2="16"/><line x1="10" x2="10.01" y1="16" y2="16"/></svg>`,
  case:        `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" ${S}><rect width="14" height="20" x="5" y="2" rx="2"/><circle cx="12" cy="6" r="1"/><rect x="8" y="10" width="8" height="4" rx="1"/><line x1="9" y1="18" x2="15" y2="18"/></svg>`,
  psu:         `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" ${S}><path d="M13 2 3 14h9l-1 8 10-12h-9l1-8z"/></svg>`,
  cooling:     `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" ${S}><circle cx="12" cy="12" r="3"/><path d="M12 2a4 4 0 0 1 4 4 4 4 0 0 0 4 4 4 4 0 0 1 0 8 4 4 0 0 0-4 4 4 4 0 0 1-8 0 4 4 0 0 0-4-4 4 4 0 0 1 0-8 4 4 0 0 0 4-4 4 4 0 0 1 4-4z"/></svg>`,
  os:          `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" ${S}><rect width="20" height="16" x="2" y="3" rx="2"/><path d="M8 21h8M12 17v4"/><path d="M7 8h2M7 12h10M7 16h4"/></svg>`,
};

/* ============================================================
   COMPONENTES DEL BUILDER
   ============================================================ */
const COMPONENTS = [
  { key: 'cpu',         label: 'Procesador',        icon: '🔧', svg: SVG_ICONS.cpu,         required: true,  hint: 'AMD o Intel — define el socket de todo' },
  { key: 'motherboard', label: 'Placa Madre',        icon: '🔌', svg: SVG_ICONS.motherboard,  required: true,  hint: 'Filtrada por socket del procesador' },
  { key: 'ram',         label: 'Memoria RAM',        icon: '💾', svg: SVG_ICONS.ram,          required: true,  hint: 'Filtrada por DDR compatible con la mother' },
  { key: 'gpu',         label: 'Placa de Video',     icon: '🎮', svg: SVG_ICONS.gpu,          required: false, hint: 'Opcional — para gaming y diseño' },
  { key: 'storage',     label: 'Disco 1',            icon: '💿', svg: SVG_ICONS.storage,      required: true,  hint: 'SSD NVMe, SSD SATA o HDD' },
  { key: 'storage2',    label: 'Disco 2',            icon: '💿', svg: SVG_ICONS.storage,      required: false, hint: 'Segundo disco opcional', categoryKey: 'storage' },
  { key: 'case',        label: 'Gabinete',           icon: '📦', svg: SVG_ICONS.case,         required: false, hint: 'Filtrado por form factor de la mother' },
  { key: 'psu',         label: 'Fuente de Poder',    icon: '⚡', svg: SVG_ICONS.psu,          required: true,  hint: 'Recomendamos el wattage mínimo según tu build' },
  { key: 'cooling',     label: 'Refrigeración',      icon: '❄️', svg: SVG_ICONS.cooling,      required: false, hint: 'Filtrado por socket compatible' },
  { key: 'os',          label: 'Sistema Operativo',  icon: '🖥️', svg: SVG_ICONS.os,           required: false, hint: 'Windows u otro OS — licencia OEM o retail' },
];

/* ============================================================
   ESTADO GLOBAL
   ============================================================ */
const state = {
  products: {},    // { cpu: [...], motherboard: [...], ... }
  selected: {},    // { cpu: productObj, ... }
  ramQty: 1,       // cantidad de módulos RAM (1, 2 o 4)
  activeKey: null, // categoría abierta en el modal
  search: '',
  loading: false,
  loadError: null,
  cartLoading: false,
};

/* ============================================================
   PARSERS DE COMPATIBILIDAD
   ============================================================ */
function getProductName(p) {
  const n = p.name;
  if (!n) return '';
  if (typeof n === 'object') return n.es || n.en || Object.values(n)[0] || '';
  return n;
}

function getPrice(p) {
  return parseFloat(
    p.promotional_price || p.price_min ||
    p.variants?.[0]?.promotional_price ||
    p.variants?.[0]?.price ||
    p.price || 0
  );
}

// El precio de la API ya ES el precio de transferencia
// El precio tarjeta (consumidor final) se deriva dividiendo
function getTransferPrice(p) {
  return getPrice(p);
}
function getRegularPrice(p) {
  return getPrice(p) / (1 - CONFIG.transferDiscount);
}

function getImage(p) {
  // p.image → Liquid-injected (images.first.src)
  // p.images[0].src → REST API response
  return p.image || p.images?.[0]?.src || p.images?.[0]?.url || '';
}

function getVariantId(p) {
  return p.variants?.[0]?.id || null;
}

function getStock(p) {
  // Liquid-injected products expose has_stock boolean (product.available)
  if (typeof p.has_stock === 'boolean') return p.has_stock ? 1 : 0;
  // REST API products use variant-level stock management
  const v = p.variants?.[0];
  if (!v) return null;
  if (!v.stock_management) return null; // sin control de stock
  return typeof v.stock === 'number' ? v.stock : null;
}

function parseSocket(name) {
  const s = name.toUpperCase();
  if (/\bAM5\b/.test(s)) return 'AM5';
  if (/\bAM4\b/.test(s)) return 'AM4';
  if (/\(1851\)|\bLGA[\s-]?1851\b/.test(s)) return 'LGA1851';
  if (/\(1700\)|\bLGA[\s-]?1700\b/.test(s)) return 'LGA1700';
  if (/\(1200\)|\bLGA[\s-]?1200\b/.test(s)) return 'LGA1200';
  if (/\(1151\)|\bLGA[\s-]?1151\b/.test(s)) return 'LGA1151';
  return null;
}

function parseDdr(name) {
  const s = name.toUpperCase();
  if (/\bDDR5\b/.test(s)) return 'DDR5';
  if (/\bDDR4\b/.test(s)) return 'DDR4';
  if (/\bDDR3\b/.test(s)) return 'DDR3';
  return null;
}

function parseFormFactor(name) {
  const s = name.toUpperCase();
  if (/E[-\s]?ATX/.test(s)) return 'E-ATX';
  if (/MINI[-\s]?ITX|\bITX\b/.test(s)) return 'Mini-ITX';
  if (/M[-\s]?ATX|MICRO[-\s]?ATX|\bMATX\b/.test(s)) return 'M-ATX';
  if (/\bATX\b/.test(s)) return 'ATX';
  return null;
}

function parseWatts(name) {
  const m = name.match(/(\d{3,4})\s*[Ww]\b/);
  return m ? parseInt(m[1]) : null;
}

// Cuántos watts del CPU debe agregar al total estimado
function estimateCpuWatts(name) {
  const s = name.toUpperCase();
  if (/RYZEN 9|THREADRIPPER/.test(s)) return 120;
  if (/RYZEN 7/.test(s)) return 105;
  if (/RYZEN 5/.test(s)) return 65;
  if (/RYZEN 3/.test(s)) return 65;
  if (/ULTRA 9|ULTRA 7/.test(s)) return 125;
  if (/ULTRA 5/.test(s)) return 65;
  if (/\bI9[\s-]/.test(s)) return 125;
  if (/\bI7[\s-]/.test(s)) return 125;
  if (/\bI5[\s-]/.test(s)) return 65;
  if (/\bI3[\s-]/.test(s)) return 58;
  return 65;
}

function estimateGpuWatts(name) {
  const s = name.toUpperCase();
  if (/4090|4080\s*SUPER|RX\s*7900\s*XTX/.test(s)) return 350;
  if (/4080|4070\s*TI\s*SUPER|7900\s*XT/.test(s)) return 285;
  if (/4070\s*SUPER|4070\s*TI|7800\s*XT/.test(s)) return 250;
  if (/4070|4060\s*TI|7700\s*XT/.test(s)) return 200;
  if (/4060|3070|7600/.test(s)) return 160;
  if (/3060|6700|4050/.test(s)) return 130;
  return 130;
}

function getRecommendedWatts() {
  let w = 50; // sistema base
  if (state.selected.cpu) w += estimateCpuWatts(getProductName(state.selected.cpu));
  if (state.selected.gpu) w += estimateGpuWatts(getProductName(state.selected.gpu));
  if (state.selected.ram) w += 10;
  if (state.selected.storage) w += 10;
  return Math.ceil((w * 1.25) / 50) * 50; // margen 25%, redondeo a 50W
}

/* ============================================================
   MOTOR DE COMPATIBILIDAD
   (MB form factor → qué cases lo aceptan)
   ============================================================ */
const CASE_ACCEPTS = {
  'E-ATX':    ['E-ATX', 'ATX', 'M-ATX', 'Mini-ITX'],
  'ATX':      ['ATX', 'M-ATX', 'Mini-ITX'],
  'M-ATX':   ['M-ATX', 'Mini-ITX'],
  'Mini-ITX': ['Mini-ITX'],
};

function checkCompatibility(key, product) {
  const name = getProductName(product);

  const selCpu  = state.selected.cpu;
  const selMb   = state.selected.motherboard;
  const cpuSock = selCpu ? parseSocket(getProductName(selCpu)) : null;
  const mbSock  = selMb  ? parseSocket(getProductName(selMb))  : null;
  const mbDdr   = selMb  ? parseDdr(getProductName(selMb))     : null;
  const mbFf    = selMb  ? parseFormFactor(getProductName(selMb)) : null;

  switch (key) {
    case 'motherboard': {
      if (!cpuSock) return { ok: true };
      const sock = parseSocket(name);
      if (!sock) return { ok: true }; // no se pudo leer, no bloquear
      if (sock !== cpuSock) return { ok: false, reason: `Socket ${sock} — tu CPU usa ${cpuSock}` };
      return { ok: true };
    }
    case 'ram': {
      if (!mbDdr) return { ok: true };
      const ddr = parseDdr(name);
      if (!ddr) return { ok: true };
      if (ddr !== mbDdr) return { ok: false, reason: `${ddr} — tu mother soporta ${mbDdr}` };
      return { ok: true };
    }
    case 'case': {
      if (!mbFf) return { ok: true };
      const caseFf = parseFormFactor(name);
      if (!caseFf) return { ok: true };
      const accepts = CASE_ACCEPTS[caseFf] || [];
      if (!accepts.includes(mbFf)) return { ok: false, reason: `Gabinete ${caseFf} no acepta mother ${mbFf}` };
      return { ok: true };
    }
    case 'cooling': {
      const sock = cpuSock || mbSock;
      if (!sock) return { ok: true };
      const coolerName = name.toUpperCase();
      const hasTags = /\bAM[45]\b|\bLGA[\s-]?\d{4}\b/.test(coolerName);
      if (!hasTags) return { ok: true }; // cooler universal
      const patterns = {
        'AM4': /\bAM4\b/,
        'AM5': /\bAM5\b/,
        'LGA1700': /\bLGA[\s-]?1700\b|\(1700\)/,
        'LGA1851': /\bLGA[\s-]?1851\b|\(1851\)/,
        'LGA1200': /\bLGA[\s-]?1200\b|\(1200\)/,
      };
      const re = patterns[sock];
      if (re && !re.test(coolerName)) return { ok: false, reason: `No compatible con socket ${sock}` };
      return { ok: true };
    }
    case 'psu': {
      // No bloqueamos, solo informamos
      return { ok: true };
    }
    default:
      return { ok: true };
  }
}

/* ============================================================
   API DE TIENDA NUBE
   ============================================================ */
async function fetchProducts(key, categoryId) {
  // Modo Liquid (producción en TN): los productos ya están inyectados en la página
  if (window.TN_BUILDER_DATA && window.TN_BUILDER_DATA[key]) {
    return window.TN_BUILDER_DATA[key];
  }

  // Modo local (proxy) o Vercel
  const isLocal = location.hostname === 'localhost' || location.hostname === '127.0.0.1';
  const qs = `category_id=${categoryId}&per_page=200&fields=id,name,images,variants,has_stock`;

  let res;
  if (isLocal) {
    res = await fetch(`/tn-api/products?${qs}`);
  } else if (CONFIG.vercelUrl) {
    res = await fetch(`${CONFIG.vercelUrl}/api/tn?path=products&${qs}`);
  } else {
    res = await fetch(
      `https://api.tiendanube.com/v1/${CONFIG.storeId}/products?${qs}`,
      { headers: { 'Authentication': `bearer ${CONFIG.apiToken}`, 'User-Agent': 'PCBuilder/1.0 (francsfernandez23@gmail.com)' } }
    );
  }
  if (!res.ok) throw new Error(`HTTP ${res.status} al cargar "${key}"`);
  return res.json();
}

async function loadAllProducts() {
  state.loading = true;
  state.loadError = null;
  render();

  // Diagnóstico: mostrar qué inyectó el Liquid (visible en consola del browser)
  const tnKeys = window.TN_BUILDER_DATA ? Object.keys(window.TN_BUILDER_DATA) : [];
  if (tnKeys.length > 0) {
    console.info('[PCBuilder] Liquid inyectó', tnKeys.length, 'categorías:', tnKeys.join(', '));
  } else {
    console.warn('[PCBuilder] window.TN_BUILDER_DATA vacío — carga por API (puede fallar por CORS fuera de localhost)');
  }

  // storage2 comparte el mismo pool que storage — no buscar dos veces
  const entries = Object.entries(CONFIG.categories).filter(([k, id]) => id > 0 && k !== 'storage2');
  const results = await Promise.allSettled(
    entries.map(([key, id]) =>
      fetchProducts(key, id).then(data => ({ key, data }))
    )
  );

  results.forEach(r => {
    if (r.status === 'fulfilled') {
      state.products[r.value.key] = r.value.data;
    }
  });
  // storage2 reutiliza el mismo array
  state.products.storage2 = state.products.storage || [];

  const failed = results.filter(r => r.status === 'rejected');
  if (failed.length === results.length) {
    // Todos fallaron → mostrar aviso (no banner de error, solo cambiar texto de slots)
    console.error('[PCBuilder] No se pudieron cargar los productos. Verificá la consola.');
    state.loadError = 'No se pudieron cargar los productos. Verificá la consola.';
  } else if (failed.length > 0) {
    console.warn('[PCBuilder] Algunas categorías fallaron:', failed.map(f => f.reason));
  }

  state.loading = false;
  render();
}

/* ============================================================
   CARRITO
   ============================================================ */
async function addAllToCart() {
  const toAdd = COMPONENTS
    .map(c => state.selected[c.key])
    .filter(Boolean);

  if (toAdd.length === 0) {
    showToast('Seleccioná al menos un componente primero');
    return;
  }

  state.cartLoading = true;
  render();

  try {
    for (const comp of COMPONENTS) {
      const product = state.selected[comp.key];
      if (!product) continue;
      const variantId = getVariantId(product);
      if (!variantId) continue;
      const qty = comp.key === 'ram' ? state.ramQty : 1;
      await fetch('/carrito/agregar', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: `add_item_id=${variantId}&add_item_quantity=${qty}`,
      });
    }
    window.location.href = '/carrito';
  } catch (e) {
    showToast('Error al agregar al carrito. Intentá de nuevo.');
    state.cartLoading = false;
    render();
  }
}

/* ============================================================
   FORMATO
   ============================================================ */
function formatPrice(amount) {
  return new Intl.NumberFormat('es-AR', {
    style: 'currency',
    currency: CONFIG.currency || 'ARS',
    minimumFractionDigits: 0,
    maximumFractionDigits: 0,
  }).format(amount);
}

function getTags(key, name) {
  const tags = [];
  const sock  = parseSocket(name);
  const ddr   = parseDdr(name);
  const ff    = parseFormFactor(name);
  const watts = parseWatts(name);

  if (sock) {
    const cls = sock.startsWith('AM') ? (sock === 'AM5' ? 'tag-am5' : 'tag-am4') : 'tag-lga';
    tags.push({ label: sock, cls });
  }
  if (ddr) {
    tags.push({ label: ddr, cls: ddr === 'DDR5' ? 'tag-ddr5' : 'tag-ddr4' });
  }
  if (ff) {
    tags.push({ label: ff, cls: 'tag-atx' });
  }
  if (watts && key === 'psu') {
    tags.push({ label: `${watts}W`, cls: 'tag-watts' });
  }
  return tags;
}

/* ============================================================
   TOAST
   ============================================================ */
function showToast(msg, duration = 3000) {
  const old = document.querySelector('.toast');
  if (old) old.remove();
  const t = document.createElement('div');
  t.className = 'toast';
  t.textContent = msg;
  document.body.appendChild(t);
  setTimeout(() => t.remove(), duration);
}

/* ============================================================
   RENDER
   ============================================================ */
function render() {
  const app = document.getElementById('pc-builder-app');
  if (!app) return;
  app.innerHTML = buildHTML();
  attachListeners();
}

function buildHTML() {
  const isConfigured = CONFIG.storeId && CONFIG.apiToken &&
    Object.values(CONFIG.categories).some(v => v > 0);

  return `
    <div class="builder-body">
      <div class="slots-panel">
        <div class="slots-section-title">Seleccioná tus componentes</div>
        ${isConfigured && state.loading
          ? `<div class="state-banner"><div class="spinner"></div>Cargando productos de la tienda...</div>`
          : ''}
        ${isConfigured && state.loadError
          ? `<div class="state-banner error">⚠️ ${state.loadError}</div>`
          : ''}
        ${!isConfigured
          ? `<div class="config-warning">
              <h3>⚙️ Configuración pendiente</h3>
              <p>Editá la sección <code>CONFIG</code> al inicio del archivo con tu<br>
              <strong>Store ID</strong>, <strong>API Token</strong> y los <strong>IDs de categorías</strong> de Tienda Nube.</p>
            </div>`
          : ''}
        ${COMPONENTS.map(c => renderSlot(c)).join('')}
      </div>
      ${renderSummary()}
    </div>
    ${state.activeKey ? renderModal() : ''}
  `;
}

function renderSlot(comp) {
  const sel = state.selected[comp.key];
  const hasProducts = (state.products[comp.key] || []).length > 0;
  const name = sel ? getProductName(sel) : '';
  const price = sel ? getTransferPrice(sel) : 0;
  const regularPrice = sel ? getRegularPrice(sel) : 0;
  const img = sel ? getImage(sel) : '';
  const isSelected = !!sel;

  const thumbHtml = isSelected && img
    ? `<div class="slot-thumb"><img src="${img}" alt="${name}" onerror="this.parentNode.innerHTML='<span class=slot-thumb-icon>${comp.icon}</span>'"></div>`
    : `<div class="slot-thumb"><span class="slot-thumb-icon">${comp.svg || comp.icon}</span></div>`;

  if (isSelected) {
    const isRam = comp.key === 'ram';
    const qty = isRam ? state.ramQty : 1;
    const totalPrice = price * qty;
    const qtyHtml = isRam
      ? `<div class="qty-stepper">
           <button class="qty-btn" data-qty-dec="ram">−</button>
           <span class="qty-val">${qty}x</span>
           <button class="qty-btn" data-qty-inc="ram">+</button>
         </div>`
      : '';
    return `
      <div class="slot selected" data-open="${comp.key}">
        ${thumbHtml}
        <div class="slot-info">
          <div class="slot-label">${comp.label}</div>
          <div class="slot-name" title="${name}">${name}</div>
          <div class="slot-price">${formatPrice(totalPrice)}${qty > 1 ? ` <small style="font-weight:400;opacity:.7">(${qty}x)</small>` : ''}</div>
          <div class="slot-price-regular">Tarjeta: ${formatPrice(regularPrice * qty)}</div>
        </div>
        <div class="slot-actions" onclick="event.stopPropagation()">
          ${qtyHtml}
          <button class="btn-change" data-open="${comp.key}">Cambiar</button>
          <button class="btn-remove" data-remove="${comp.key}" title="Quitar">✕</button>
        </div>
      </div>`;
  }

  return `
    <div class="slot empty-slot" data-open="${comp.key}">
      ${thumbHtml}
      <div class="slot-info">
        <div class="slot-label">${comp.label}</div>
        <div class="slot-name">${hasProducts ? 'Seleccionar ' + comp.label.toLowerCase() + '...' : (state.loading ? '— cargando —' : 'Sin productos disponibles')}</div>
        ${!comp.required ? '<span class="slot-optional-tag">Opcional</span>' : ''}
      </div>
      <span class="slot-cta">Elegir</span>
    </div>`;
}

function renderSummary() {
  const total = COMPONENTS.reduce((sum, c) => {
    const sel = state.selected[c.key];
    if (!sel) return sum;
    const qty = c.key === 'ram' ? state.ramQty : 1;
    return sum + getTransferPrice(sel) * qty;
  }, 0);

  const selectedCount = Object.values(state.selected).filter(Boolean).length;
  const recommendedWatts = getRecommendedWatts();

  const items = COMPONENTS.map(c => {
    const sel = state.selected[c.key];
    if (sel) {
      const img = getImage(sel);
      const thumbHtml = img
        ? `<div class="summary-item-thumb"><img src="${img}" alt="" onerror="this.parentNode.innerHTML='${c.icon}'"></div>`
        : `<div class="summary-item-thumb">${c.svg || c.icon}</div>`;
      const itemQty = c.key === 'ram' ? state.ramQty : 1;
      const itemPrice = getTransferPrice(sel) * itemQty;
      const qtyLabel = itemQty > 1 ? ` <small style="opacity:.6">(×${itemQty})</small>` : '';
      return `<div class="summary-item">
        ${thumbHtml}
        <div class="summary-item-info">
          <div class="summary-item-label">${c.label}${qtyLabel}</div>
          <div class="summary-item-name" title="${getProductName(sel)}">${getProductName(sel)}</div>
        </div>
        <div class="summary-item-price">${formatPrice(itemPrice)}</div>
      </div>`;
    }
    return `<div class="summary-item empty">
      <div class="summary-item-thumb">${c.svg || c.icon}</div>
      <div class="summary-item-info">
        <div class="summary-item-label">${c.label}</div>
        <div class="summary-item-name">Sin seleccionar</div>
      </div>
    </div>`;
  }).join('');

  const powerHtml = (state.selected.cpu || state.selected.gpu)
    ? `<div class="power-estimate">⚡ <strong>${recommendedWatts}W</strong> mínimo recomendado para tu build</div>`
    : '';

  return `
    <div class="summary-panel">
      <div class="summary-card">
        <div class="summary-header">
          <div class="summary-header-dot"></div>
          Tu configuración
        </div>
        <div class="summary-items">${items}</div>
        <div class="summary-footer">
          <div class="summary-total-row">
            <span class="summary-total-label">Total estimado</span>
            <span class="summary-total-price">${formatPrice(total)}</span>
          </div>
          <div class="summary-parts-count">${selectedCount} de ${COMPONENTS.length} componentes seleccionados</div>
          ${powerHtml}
          <button id="btn-add-cart" class="btn-cart" ${state.cartLoading || selectedCount === 0 ? 'disabled' : ''}>
            ${state.cartLoading ? '⏳ Agregando al carrito...' : '🛒 AGREGAR TODO AL CARRITO'}
          </button>
          ${selectedCount > 0
            ? `<button id="btn-clear" class="btn-clear">Limpiar selección</button>`
            : ''}
        </div>
      </div>
    </div>`;
}

function renderModal() {
  const key = state.activeKey;
  const comp = COMPONENTS.find(c => c.key === key);
  if (!comp) return '';

  const productKey = comp.categoryKey || key;
  const allProducts = state.products[productKey] || [];
  const search = state.search.toLowerCase().trim();

  // Enriquecer con compatibilidad
  const enriched = allProducts.map(p => {
    const compat = checkCompatibility(productKey, p);
    return { ...p, _compat: compat };
  });

  // Ocultar sin stock
  const inStock = enriched.filter(p => { const s = getStock(p); return s === null || s > 0; });

  // Separar compatibles / incompatibles
  const compatible   = inStock.filter(p => p._compat.ok);
  const incompatible = inStock.filter(p => !p._compat.ok);
  const sorted = [...compatible, ...incompatible];

  // Filtrar por búsqueda
  const filtered = search
    ? sorted.filter(p => getProductName(p).toLowerCase().includes(search))
    : sorted;

  const hasIncompat = incompatible.length > 0 && !search;
  const selectedProduct = state.selected[key];

  const mbDdr  = state.selected.motherboard ? parseDdr(getProductName(state.selected.motherboard)) : null;
  const cpuSock = state.selected.cpu ? parseSocket(getProductName(state.selected.cpu)) : null;
  const mbSock  = state.selected.motherboard ? parseSocket(getProductName(state.selected.motherboard)) : null;

  let compatNotice = '';
  if (key === 'motherboard' && cpuSock)
    compatNotice = `🔌 Mostrando mothers socket <strong>${cpuSock}</strong> primero (compatibles con tu procesador)`;
  if (key === 'ram' && mbDdr)
    compatNotice = `💾 Mostrando módulos <strong>${mbDdr}</strong> primero (compatibles con tu mother)`;
  if (key === 'case' && (mbSock || cpuSock))
    compatNotice = `📦 Ordenado por compatibilidad de form factor con tu placa madre`;
  if (key === 'cooling' && (cpuSock || mbSock))
    compatNotice = `❄️ Mostrando coolers compatibles con socket <strong>${cpuSock || mbSock}</strong> primero`;
  if (key === 'psu' && (state.selected.cpu || state.selected.gpu)) {
    const rw = getRecommendedWatts();
    compatNotice = `⚡ Recomendamos mínimo <strong>${rw}W</strong> para tu configuración actual`;
  }

  const cards = filtered.map(p => {
    const name = getProductName(p);
    const price = getTransferPrice(p);
    const regularPrice = getRegularPrice(p);
    const img = getImage(p);
    const tags = getTags(key, name);
    const isSelected = selectedProduct && selectedProduct.id === p.id;
    const isIncompat = !p._compat.ok;
    const stock = getStock(p);

    const tagHtml = tags.map(t =>
      `<span class="product-tag ${t.cls}">${t.label}</span>`
    ).join('');

    const imgHtml = img
      ? `<div class="product-img-wrap"><img class="product-img" src="${img}" alt="${name}" loading="lazy" onerror="this.parentNode.innerHTML='<div class=product-img-placeholder>${comp.icon}</div>'"></div>`
      : `<div class="product-img-wrap"><div class="product-img-placeholder">${comp.svg || comp.icon}</div></div>`;

    const stockHtml = stock !== null
      ? `<div class="product-stock ${stock === 0 ? 'out' : ''}">${stock === 0 ? 'Sin stock' : stock > 10 ? '+10 en stock' : `${stock} en stock`}</div>`
      : '';

    const cuotasHtml = regularPrice > 0
      ? `<div class="product-cuotas">6 x ${formatPrice(regularPrice / 6)} sin interés</div>`
      : '';

    return `
      <div class="product-card ${isIncompat ? 'incompatible' : ''} ${isSelected ? 'currently-selected' : ''}"
           data-select="${key}" data-pid="${p.id}" ${isIncompat ? `title="${p._compat.reason || 'Incompatible'}"` : ''}>
        ${imgHtml}
        <div class="product-body">
          ${cuotasHtml}
          <div class="product-name">${name}</div>
          ${tagHtml ? `<div class="product-tags">${tagHtml}</div>` : ''}
          ${isIncompat ? `<div class="product-incompat">⚠️ ${p._compat.reason}</div>` : ''}
          <div class="product-prices">
            <div class="product-price-wrap">
              <div class="product-price">${formatPrice(price)}</div>
              <div class="product-price-sub">con Transferencia o depósito</div>
            </div>
            <div class="product-price-card">
              <div class="product-price-card-amount">${formatPrice(regularPrice)}</div>
              <div class="product-price-card-label">Tarjeta / otros medios</div>
            </div>
          </div>
          ${stockHtml}
        </div>
      </div>`;
  }).join('');

  const noResultsHtml = filtered.length === 0 ? `
    <div class="no-products">
      <div class="np-icon">${comp.icon}</div>
      <div>${search ? 'Sin resultados para tu búsqueda' : 'No hay productos en esta categoría'}</div>
    </div>` : '';

  return `
    <div class="builder-overlay" id="modal-overlay">
      <div class="builder-modal" id="modal-inner">
        <div class="modal-header">
          <div>
            <div class="modal-title">${comp.icon} ${comp.label}</div>
            <div class="modal-subtitle">${comp.hint}</div>
          </div>
          <button class="modal-close" id="modal-close">✕</button>
        </div>
        <div class="modal-filters">
          <input class="filter-search" id="modal-search" placeholder="Buscar en ${comp.label.toLowerCase()}..." value="${state.search}">
          <span class="filter-count">${filtered.length} producto${filtered.length !== 1 ? 's' : ''}</span>
        </div>
        ${compatNotice ? `<div style="padding:0 24px 0"><div class="compat-notice">${compatNotice}</div></div>` : ''}
        <div class="modal-body">
          <div class="products-grid">${cards}</div>
          ${noResultsHtml}
        </div>
      </div>
    </div>`;
}

/* ============================================================
   EVENT LISTENERS
   ============================================================ */
function attachListeners() {
  // Abrir modal desde slot
  document.querySelectorAll('[data-open]').forEach(el => {
    el.addEventListener('click', e => {
      const key = el.dataset.open;
      if (!key) return;
      const products = state.products[key];
      if (!products || products.length === 0) {
        showToast('Los productos todavía se están cargando...');
        return;
      }
      state.activeKey = key;
      state.search = '';
      render();
    });
  });

  // Quitar componente
  document.querySelectorAll('[data-remove]').forEach(el => {
    el.addEventListener('click', e => {
      e.stopPropagation();
      const key = el.dataset.remove;
      delete state.selected[key];
      if (key === 'ram') state.ramQty = 1;
      render();
    });
  });

  // Stepper cantidad RAM
  document.querySelectorAll('[data-qty-inc]').forEach(btn => {
    btn.addEventListener('click', e => {
      e.stopPropagation();
      const maxQty = [1, 2, 4];
      const cur = state.ramQty;
      const idx = maxQty.indexOf(cur);
      state.ramQty = maxQty[Math.min(idx + 1, maxQty.length - 1)];
      render();
    });
  });
  document.querySelectorAll('[data-qty-dec]').forEach(btn => {
    btn.addEventListener('click', e => {
      e.stopPropagation();
      const maxQty = [1, 2, 4];
      const cur = state.ramQty;
      const idx = maxQty.indexOf(cur);
      state.ramQty = maxQty[Math.max(idx - 1, 0)];
      render();
    });
  });

  // Carrito
  const btnCart = document.getElementById('btn-add-cart');
  if (btnCart) btnCart.addEventListener('click', addAllToCart);

  // Limpiar todo
  const btnClear = document.getElementById('btn-clear');
  if (btnClear) btnClear.addEventListener('click', () => {
    if (confirm('¿Borrar toda la selección?')) {
      state.selected = {};
      render();
    }
  });

  // Modal: cerrar con overlay o botón
  const overlay = document.getElementById('modal-overlay');
  const inner   = document.getElementById('modal-inner');
  if (overlay) {
    overlay.addEventListener('click', e => {
      if (!inner.contains(e.target)) closeModal();
    });
  }
  const closeBtn = document.getElementById('modal-close');
  if (closeBtn) closeBtn.addEventListener('click', closeModal);

  // Modal: búsqueda
  const searchInput = document.getElementById('modal-search');
  if (searchInput) {
    searchInput.addEventListener('input', e => {
      state.search = e.target.value;
      renderModal_update();
    });
    searchInput.focus();
  }

  // Seleccionar producto
  document.querySelectorAll('[data-select]').forEach(card => {
    card.addEventListener('click', () => {
      const key = card.dataset.select;
      const pid = parseInt(card.dataset.pid);
      const products = state.products[key] || [];
      const product = products.find(p => p.id === pid);
      if (!product) return;

      // Verificar compatibilidad — incompatibles se ignoran
      const compat = checkCompatibility(key, product);
      if (!compat.ok) {
        showToast(`⚠️ ${compat.reason} — elegí un compatible`);
        return;
      }

      state.selected[key] = product;

      // Limpiar selecciones dependientes si cambia algo crítico
      if (key === 'cpu') {
        const newSock = parseSocket(getProductName(product));
        const oldMb = state.selected.motherboard;
        if (oldMb) {
          const mbSock = parseSocket(getProductName(oldMb));
          if (mbSock && mbSock !== newSock) {
            delete state.selected.motherboard;
            delete state.selected.ram;
            showToast('⚠️ Se deseleccionó la mother (socket incompatible)');
          }
        }
      }
      if (key === 'motherboard') {
        const newDdr = parseDdr(getProductName(product));
        const oldRam = state.selected.ram;
        if (oldRam) {
          const ramDdr = parseDdr(getProductName(oldRam));
          if (ramDdr && ramDdr !== newDdr) {
            delete state.selected.ram;
            showToast('⚠️ Se deseleccionó la RAM (DDR incompatible)');
          }
        }
      }

      closeModal();
    });
  });

  // Cerrar modal con Escape
  document.onkeydown = e => {
    if (e.key === 'Escape' && state.activeKey) closeModal();
  };
}

function closeModal() {
  state.activeKey = null;
  state.search = '';
  render();
}

// Re-render solo el grid dentro del modal (para búsqueda fluida)
function renderModal_update() {
  const key = state.activeKey;
  const comp = COMPONENTS.find(c => c.key === key);
  if (!comp) return;

  const productKey = comp.categoryKey || key;
  const allProducts = state.products[productKey] || [];
  const search = state.search.toLowerCase().trim();
  const enriched = allProducts.map(p => ({ ...p, _compat: checkCompatibility(productKey, p) }));
  const inStock2 = enriched.filter(p => { const s = getStock(p); return s === null || s > 0; });
  const sorted = [...inStock2.filter(p => p._compat.ok), ...inStock2.filter(p => !p._compat.ok)];
  const filtered = search ? sorted.filter(p => getProductName(p).toLowerCase().includes(search)) : sorted;

  const selectedProduct = state.selected[key];
  const grid = document.querySelector('.products-grid');
  const countEl = document.querySelector('.filter-count');
  if (countEl) countEl.textContent = `${filtered.length} producto${filtered.length !== 1 ? 's' : ''}`;
  if (!grid) return;

  grid.innerHTML = filtered.map(p => {
    const name = getProductName(p);
    const price = getTransferPrice(p);
    const regularPrice = getRegularPrice(p);
    const img = getImage(p);
    const tags = getTags(key, name);
    const isSelected = selectedProduct && selectedProduct.id === p.id;
    const isIncompat = !p._compat.ok;
    const stock = getStock(p);
    const tagHtml = tags.map(t => `<span class="product-tag ${t.cls}">${t.label}</span>`).join('');
    const imgHtml = img
      ? `<div class="product-img-wrap"><img class="product-img" src="${img}" alt="${name}" loading="lazy" onerror="this.parentNode.innerHTML='<div class=product-img-placeholder>${comp.icon}</div>'"></div>`
      : `<div class="product-img-wrap"><div class="product-img-placeholder">${comp.svg || comp.icon}</div></div>`;
    const stockHtml = stock !== null
      ? `<div class="product-stock ${stock === 0 ? 'out' : ''}">${stock === 0 ? 'Sin stock' : stock > 10 ? '+10 en stock' : `${stock} en stock`}</div>`
      : '';
    const cuotasHtml = regularPrice > 0 ? `<div class="product-cuotas">6 x ${formatPrice(regularPrice / 6)} sin interés</div>` : '';
    return `
      <div class="product-card ${isIncompat ? 'incompatible' : ''} ${isSelected ? 'currently-selected' : ''}"
           data-select="${key}" data-pid="${p.id}">
        ${imgHtml}
        <div class="product-body">
          ${cuotasHtml}
          <div class="product-name">${name}</div>
          ${tagHtml ? `<div class="product-tags">${tagHtml}</div>` : ''}
          ${isIncompat ? `<div class="product-incompat">⚠️ ${p._compat.reason}</div>` : ''}
          <div class="product-prices">
            <div class="product-price-wrap">
              <div class="product-price">${formatPrice(price)}</div>
              <div class="product-price-sub">con Transferencia o depósito</div>
            </div>
            <div class="product-price-card">
              <div class="product-price-card-amount">${formatPrice(regularPrice)}</div>
              <div class="product-price-card-label">Tarjeta / otros medios</div>
            </div>
          </div>
          ${stockHtml}
        </div>
      </div>`;
  }).join('');

  // Re-attach card listeners
  document.querySelectorAll('[data-select]').forEach(card => {
    card.addEventListener('click', () => {
      const pid = parseInt(card.dataset.pid);
      const product = allProducts.find(p => p.id === pid);
      if (!product) return;
      const compat = checkCompatibility(key, product);
      if (!compat.ok) { showToast(`⚠️ ${compat.reason}`); return; }
      state.selected[key] = product;
      if (key === 'cpu') {
        const newSock = parseSocket(getProductName(product));
        const oldMb = state.selected.motherboard;
        if (oldMb && parseSocket(getProductName(oldMb)) !== newSock) {
          delete state.selected.motherboard;
          delete state.selected.ram;
          showToast('⚠️ Se deseleccionó la mother (socket incompatible)');
        }
      }
      if (key === 'motherboard') {
        const newDdr = parseDdr(getProductName(product));
        const oldRam = state.selected.ram;
        if (oldRam && parseDdr(getProductName(oldRam)) !== newDdr) {
          delete state.selected.ram;
          showToast('⚠️ Se deseleccionó la RAM (DDR incompatible)');
        }
      }
      closeModal();
    });
  });
}

/* ============================================================
   INIT
   ============================================================ */
document.addEventListener('DOMContentLoaded', async () => {
  render();
  const isConfigured = CONFIG.storeId && CONFIG.apiToken &&
    Object.values(CONFIG.categories).some(v => v > 0);
  if (!isConfigured) return;

  // Modo Liquid (producción TN): descuento inyectado directamente por el template
  if (typeof window.TN_TRANSFER_DISCOUNT === 'number' && window.TN_TRANSFER_DISCOUNT > 0) {
    CONFIG.transferDiscount = window.TN_TRANSFER_DISCOUNT;
    console.log(`[builder] Descuento transferencia (Liquid): ${Math.round(window.TN_TRANSFER_DISCOUNT * 100)}%`);
  } else {
    // Modo local o Vercel: detectar descuento desde el proxy
    const isLocal = location.hostname === 'localhost' || location.hostname === '127.0.0.1';
    const discountUrl = isLocal ? '/tn-discount' : (CONFIG.vercelUrl ? `${CONFIG.vercelUrl}/api/tn?path=discount` : null);
    if (discountUrl) {
      try {
        const r = await fetch(discountUrl);
        const d = await r.json();
        if (d.discount > 0) {
          CONFIG.transferDiscount = d.discount;
          console.log(`[builder] Descuento transferencia (proxy): ${Math.round(d.discount * 100)}%`);
        }
      } catch (_) {}
    }
  }

  loadAllProducts();
});
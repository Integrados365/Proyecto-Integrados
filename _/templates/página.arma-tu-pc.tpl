<!-- ============================================================
     ARMADOR DE PC - integradosargentinos.com
     IDs de categoría actualizados desde la tienda real.
     Para agregar/cambiar categorías: editá CFG.cats más abajo.
     ============================================================ -->

<style>
:root {
  --apc-primary:   #111111;
  --apc-accent:    #29abe2;
  --apc-accent-dk: #1a8bc4;
  --apc-bg:        #f5f7f9;
  --apc-white:     #ffffff;
  --apc-border:    #e0e4ea;
  --apc-text:      #222222;
  --apc-muted:     #6b7280;
  --apc-success:   #16a34a;
  --apc-warning:   #d97706;
  --apc-danger:    #dc2626;
  --apc-radius:    10px;
  --apc-shadow:    0 2px 10px rgba(0,0,0,0.08);
  --apc-transition:0.18s ease;
}

#armador-pc *, #armador-pc *::before, #armador-pc *::after {
  box-sizing: border-box; margin: 0; padding: 0;
}

#armador-pc {
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Arial, sans-serif;
  color: var(--apc-text);
  background: var(--apc-bg);
  padding: 28px 0 48px;
}

/* HEADER */
.apc-header {
  text-align: center;
  padding: 28px 16px 24px;
  background: linear-gradient(135deg, #111111 0%, #1a2c3e 100%);
  margin-bottom: 28px;
}
.apc-header h1 {
  font-size: 1.9rem;
  font-weight: 800;
  color: #ffffff;
  letter-spacing: -0.5px;
}
.apc-header p {
  color: rgba(255,255,255,0.65);
  margin-top: 6px;
  font-size: 1rem;
}

/* PRICE MODE TOGGLE */
.apc-price-toggle {
  display: inline-flex;
  gap: 0;
  background: rgba(255,255,255,0.12);
  border-radius: 100px;
  padding: 4px;
  margin-top: 16px;
}
.apc-price-toggle button {
  padding: 7px 18px;
  border-radius: 100px;
  border: none;
  background: none;
  color: rgba(255,255,255,0.7);
  font-size: 0.85rem;
  font-weight: 600;
  cursor: pointer;
  transition: all var(--apc-transition);
}
.apc-price-toggle button.active {
  background: var(--apc-accent);
  color: #fff;
}

/* PRECIO TRANSFERENCIA (estilo caja azul como la tienda) */
.apc-price-transfer {
  background: linear-gradient(135deg, #29abe2 0%, #1a8bc4 100%);
  border-radius: 8px;
  padding: 6px 10px 4px;
  margin-bottom: 4px;
}
.apc-price-transfer .apc-card-price {
  color: #fff;
  font-size: 1rem;
}
.apc-price-transfer-lbl {
  font-size: 0.65rem;
  color: rgba(255,255,255,0.85);
  font-weight: 500;
}
.apc-price-card {
  font-size: 0.8rem;
  color: var(--apc-muted);
  padding: 0 10px 8px;
}
.apc-price-card strong {
  color: var(--apc-text);
  font-size: 0.88rem;
}

/* LAYOUT */
.apc-wrapper {
  display: flex;
  gap: 22px;
  max-width: 1180px;
  margin: 0 auto;
  padding: 0 16px;
  align-items: flex-start;
}
.apc-main   { flex: 1; min-width: 0; }
.apc-sidebar { width: 310px; flex-shrink: 0; position: sticky; top: 16px; }

/* STEPS BAR */
.apc-steps {
  display: flex;
  gap: 6px;
  overflow-x: auto;
  padding-bottom: 6px;
  margin-bottom: 18px;
  scrollbar-width: thin;
}
.apc-steps::-webkit-scrollbar      { height: 3px; }
.apc-steps::-webkit-scrollbar-track{ background: var(--apc-border); }
.apc-steps::-webkit-scrollbar-thumb{ background: var(--apc-accent); border-radius: 4px; }

.apc-step {
  flex-shrink: 0;
  display: flex;
  align-items: center;
  gap: 7px;
  padding: 10px 18px;
  border-radius: 100px;
  border: 2px solid var(--apc-border);
  background: var(--apc-white);
  cursor: pointer;
  font-size: 0.92rem;
  font-weight: 600;
  white-space: nowrap;
  transition: all var(--apc-transition);
  color: var(--apc-muted);
}
.apc-step:hover                         { border-color: var(--apc-accent); color: var(--apc-accent); }
.apc-step.active                        { background: var(--apc-accent); border-color: var(--apc-accent); color: #fff; }
.apc-step.done                          { border-color: var(--apc-success); color: var(--apc-success); background: #f0fdf4; }
.apc-step.done.active                   { background: var(--apc-success); border-color: var(--apc-success); color: #fff; }
.apc-step-check                         { display: none; font-size: 11px; }
.apc-step.done .apc-step-check         { display: inline; }

/* PANEL PRINCIPAL */
.apc-panel {
  background: var(--apc-white);
  border-radius: var(--apc-radius);
  box-shadow: var(--apc-shadow);
  overflow: hidden;
}
.apc-panel-head {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 18px 22px;
  border-bottom: 1px solid var(--apc-border);
}
.apc-panel-title {
  font-size: 1.05rem;
  font-weight: 700;
  display: flex;
  align-items: center;
  gap: 8px;
}
.apc-badge-opt {
  font-size: 0.7rem;
  font-weight: 500;
  background: #fef3c7;
  color: #92400e;
  padding: 2px 8px;
  border-radius: 100px;
}
.apc-skip-btn {
  font-size: 0.8rem;
  color: var(--apc-muted);
  background: none;
  border: 1px solid var(--apc-border);
  padding: 5px 13px;
  border-radius: 100px;
  cursor: pointer;
  transition: all var(--apc-transition);
}
.apc-skip-btn:hover { border-color: var(--apc-muted); color: var(--apc-text); }

/* SEARCH */
.apc-search-wrap {
  padding: 14px 22px;
  border-bottom: 1px solid var(--apc-border);
}
.apc-search {
  width: 100%;
  padding: 9px 14px;
  border: 1.5px solid var(--apc-border);
  border-radius: var(--apc-radius);
  font-size: 0.875rem;
  outline: none;
  transition: border-color var(--apc-transition);
  background: var(--apc-bg);
}
.apc-search:focus { border-color: var(--apc-accent); background: #fff; }

/* GRID DE PRODUCTOS */
.apc-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(195px, 1fr));
  gap: 14px;
  padding: 18px 22px;
  max-height: 510px;
  overflow-y: auto;
}

/* TARJETA DE PRODUCTO */
.apc-card {
  border: 2px solid var(--apc-border);
  border-radius: var(--apc-radius);
  overflow: hidden;
  cursor: pointer;
  transition: all var(--apc-transition);
  background: var(--apc-white);
  position: relative;
  user-select: none;
}
.apc-card:hover:not(.apc-incompat) {
  border-color: var(--apc-accent);
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(230,57,70,0.12);
}
.apc-card.apc-selected {
  border-color: var(--apc-accent);
  background: #fff5f6;
}
.apc-card.apc-incompat {
  opacity: 0.45;
  cursor: not-allowed;
}

.apc-badge-sel {
  position: absolute;
  top: 8px; right: 8px;
  background: var(--apc-accent);
  color: #fff;
  border-radius: 50%;
  width: 26px; height: 26px;
  display: none;
  align-items: center;
  justify-content: center;
  font-size: 13px;
  z-index: 2;
  font-weight: 700;
}
.apc-card.apc-selected .apc-badge-sel { display: flex; }

.apc-badge-incompat {
  position: absolute;
  top: 8px; left: 8px;
  background: var(--apc-danger);
  color: #fff;
  font-size: 0.65rem;
  font-weight: 700;
  padding: 2px 7px;
  border-radius: 4px;
  display: none;
}
.apc-card.apc-incompat .apc-badge-incompat { display: block; }

.apc-card-img {
  width: 100%;
  aspect-ratio: 1;
  object-fit: contain;
  padding: 10px;
  background: #fafafa;
}
.apc-card-img-ph {
  width: 100%;
  aspect-ratio: 1;
  background: #f5f5f5;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 2.5rem;
}
.apc-card-body { padding: 10px 12px 12px; }
.apc-card-name {
  font-size: 0.82rem;
  font-weight: 600;
  line-height: 1.35;
  margin-bottom: 6px;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}
/* Controles cantidad multi-select */
.apc-qty-ctrl {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  padding: 8px 12px;
  border-top: 1px solid var(--apc-border);
  background: #fff8f8;
}
.apc-qty-ctrl button {
  width: 26px; height: 26px;
  border-radius: 50%;
  border: 1.5px solid var(--apc-accent);
  background: none;
  color: var(--apc-accent);
  font-size: 1rem; font-weight: 700;
  cursor: pointer;
  display: flex; align-items: center; justify-content: center;
  transition: all var(--apc-transition);
  line-height: 1;
}
.apc-qty-ctrl button:hover { background: var(--apc-accent); color: #fff; }
.apc-qty-ctrl span { font-weight: 700; font-size: 0.9rem; min-width: 24px; text-align: center; color: var(--apc-accent); }

/* Badge "Podés elegir varios" */
.apc-badge-multi {
  font-size: 0.7rem; font-weight: 500;
  background: #e0f2fe; color: #0369a1;
  padding: 2px 8px; border-radius: 100px;
}

/* Botón Continuar (pasos multi) */
.apc-next-wrap {
  padding: 12px 22px;
  border-top: 1px solid var(--apc-border);
  text-align: right;
  background: #fafafa;
}
.apc-next-btn {
  padding: 9px 22px;
  background: linear-gradient(135deg, #29abe2 0%, #1a8bc4 100%); color: #fff;
  border: none; border-radius: var(--apc-radius);
  font-size: 0.875rem; font-weight: 600;
  cursor: pointer;
  transition: background var(--apc-transition);
}
.apc-next-btn:hover { background: linear-gradient(135deg, #1a9ed8 0%, #1278aa 100%); }

.apc-card-price {
  font-size: 0.95rem;
  font-weight: 800;
  color: var(--apc-accent);
}

/* ESTADOS VACÍOS / CARGANDO */
.apc-loading, .apc-empty {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 52px 24px;
  gap: 12px;
  color: var(--apc-muted);
  font-size: 0.9rem;
  text-align: center;
  grid-column: 1 / -1;
}
.apc-spinner {
  width: 34px; height: 34px;
  border: 3px solid var(--apc-border);
  border-top-color: var(--apc-accent);
  border-radius: 50%;
  animation: apc-spin 0.75s linear infinite;
}
@keyframes apc-spin { to { transform: rotate(360deg); } }

/* SIDEBAR */
.apc-sum-card {
  background: var(--apc-white);
  border-radius: var(--apc-radius);
  box-shadow: var(--apc-shadow);
  overflow: hidden;
}
.apc-sum-head {
  padding: 16px 18px;
  background: var(--apc-primary);
  color: #fff;
}
.apc-sum-head h3     { font-size: 1rem; font-weight: 700; }
.apc-sum-subtitle    { font-size: 0.78rem; opacity: 0.7; margin-top: 2px; }

.apc-sum-body        { padding: 4px 0; }
.apc-sum-item {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 9px 18px;
  border-bottom: 1px solid var(--apc-border);
}
.apc-sum-item:last-child { border-bottom: none; }
.apc-sum-ico  { font-size: 1.1rem; flex-shrink: 0; }
.apc-sum-info { flex: 1; min-width: 0; }
.apc-sum-cat  { font-size: 0.68rem; color: var(--apc-muted); text-transform: uppercase; letter-spacing: 0.4px; }
.apc-sum-name {
  font-size: 0.78rem;
  font-weight: 600;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}
.apc-sum-name.apc-sum-empty { color: #c0c0c0; font-weight: 400; font-style: italic; }
.apc-sum-price { font-size: 0.82rem; font-weight: 700; color: var(--apc-accent); flex-shrink: 0; }
.apc-sum-del {
  background: none; border: none; cursor: pointer;
  color: #ccc; font-size: 17px; padding: 0 2px;
  transition: color var(--apc-transition); flex-shrink: 0; line-height: 1;
}
.apc-sum-del:hover { color: var(--apc-danger); }

/* TOTAL */
.apc-total-wrap {
  padding: 12px 14px;
  background: #f8fafc;
  border-top: 2px solid var(--apc-border);
  display: flex;
  gap: 10px;
}
.apc-total-block {
  flex: 1;
  border-radius: var(--apc-radius);
  padding: 10px 12px;
  min-width: 0;
}
.apc-total-block.apc-total-transfer {
  background: linear-gradient(135deg, #29abe2 0%, #1a8bc4 100%);
}
.apc-total-block.apc-total-card {
  background: #fff;
  border: 1.5px solid var(--apc-border);
}
.apc-total-lbl {
  font-size: 0.65rem;
  font-weight: 600;
  letter-spacing: 0.02em;
  text-transform: uppercase;
  margin-bottom: 2px;
}
.apc-total-transfer .apc-total-lbl { color: rgba(255,255,255,0.85); }
.apc-total-card    .apc-total-lbl { color: var(--apc-muted); }
.apc-total-amt {
  font-size: 1.2rem;
  font-weight: 800;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}
.apc-total-transfer .apc-total-amt { color: #fff; }
.apc-total-card    .apc-total-amt { color: var(--apc-primary); }

/* COMPATIBILIDAD */
.apc-compat { padding: 10px 18px; display: none; }
.apc-compat.show { display: block; }
.apc-compat-ok  { background:#dcfce7; color:#166534; padding:8px 12px; border-radius:7px; font-size:0.78rem; }
.apc-compat-err { background:#fee2e2; color:#991b1b; padding:8px 12px; border-radius:7px; font-size:0.78rem; }

/* BOTONES CTA */
.apc-cta { padding: 14px 18px; display: flex; flex-direction: column; gap: 8px; }
.apc-btn-cart {
  width: 100%;
  padding: 13px;
  background: linear-gradient(135deg, #29abe2 0%, #1a8bc4 100%);
  color: #fff;
  border: none;
  border-radius: var(--apc-radius);
  font-size: 0.95rem;
  font-weight: 700;
  cursor: pointer;
  transition: all var(--apc-transition);
  display: flex; align-items: center; justify-content: center; gap: 8px;
}
.apc-btn-cart:hover:not(:disabled) { background: linear-gradient(135deg, #1a9ed8 0%, #1278aa 100%); transform: translateY(-1px); }
.apc-btn-cart:disabled { background: #d1d5db; cursor: not-allowed; transform: none; }

.apc-btn-reset {
  width: 100%;
  padding: 9px;
  background: none;
  color: var(--apc-muted);
  border: 1px solid var(--apc-border);
  border-radius: var(--apc-radius);
  font-size: 0.82rem;
  cursor: pointer;
  transition: all var(--apc-transition);
}
.apc-btn-reset:hover { border-color: var(--apc-muted); color: var(--apc-text); }

/* MODAL ÉXITO */
.apc-overlay {
  position: fixed; inset: 0;
  background: rgba(0,0,0,0.5);
  display: none;
  align-items: center; justify-content: center;
  z-index: 9999;
}
.apc-overlay.show { display: flex; }
.apc-modal {
  background: #fff;
  border-radius: 14px;
  padding: 40px 32px;
  text-align: center;
  max-width: 360px; width: 90%;
  animation: apc-up 0.28s ease;
}
@keyframes apc-up { from { opacity:0; transform:translateY(20px); } to { opacity:1; transform:translateY(0); } }
.apc-modal-ico  { font-size: 3.5rem; margin-bottom: 12px; }
.apc-modal h2   { font-size: 1.4rem; font-weight: 800; color: var(--apc-primary); margin-bottom: 8px; }
.apc-modal p    { color: var(--apc-muted); font-size: 0.9rem; margin-bottom: 22px; }
.apc-modal-btns { display: flex; flex-direction: column; gap: 10px; }
.apc-modal-btns a {
  display: block; padding: 12px;
  background: linear-gradient(135deg, #29abe2 0%, #1a8bc4 100%); color: #fff;
  border-radius: 8px; font-weight: 700; font-size: 0.95rem;
  text-decoration: none; transition: background var(--apc-transition);
}
.apc-modal-btns a:hover { background: #1a8bc4; }
.apc-modal-btns button {
  padding: 11px;
  background: none; border: 1px solid var(--apc-border);
  border-radius: 8px; cursor: pointer; font-size: 0.85rem;
  color: var(--apc-muted); transition: all var(--apc-transition);
}
.apc-modal-btns button:hover { border-color: var(--apc-muted); color: var(--apc-text); }

/* ===== ICONOS SVG ===== */
.apc-ico { display:inline-flex; align-items:center; justify-content:center; flex-shrink:0; }
.apc-ico svg { display:block; }
.apc-step  .apc-ico svg { width:17px; height:17px; }
.apc-panel-title .apc-ico svg { width:20px; height:20px; }
.apc-sum-ico .apc-ico svg { width:16px; height:16px; }
.apc-card-img-ph .apc-ico svg { width:56px; height:56px; }

/* ===== WATTS ===== */
.apc-watts-wrap {
  padding: 12px 18px 2px;
  border-top: 1px solid var(--apc-border);
}
.apc-watts-title {
  font-size: 0.72rem;
  text-transform: uppercase;
  letter-spacing: 0.5px;
  color: var(--apc-muted);
  margin-bottom: 8px;
  font-weight: 600;
}
.apc-watts-bar-bg {
  height: 6px;
  background: var(--apc-border);
  border-radius: 100px;
  overflow: hidden;
  margin-bottom: 8px;
}
.apc-watts-bar-fill {
  height: 100%;
  border-radius: 100px;
  background: var(--apc-success);
  transition: width 0.4s ease, background 0.3s;
  width: 0%;
}
.apc-watts-bar-fill.warn { background: var(--apc-warning); }
.apc-watts-bar-fill.danger { background: var(--apc-danger); }
.apc-watts-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 4px;
}
.apc-watts-lbl { font-size: 0.76rem; color: var(--apc-muted); }
.apc-watts-val { font-size: 0.82rem; font-weight: 700; color: var(--apc-text); }
.apc-watts-rec {
  font-size: 0.74rem;
  padding: 3px 8px;
  border-radius: 100px;
  font-weight: 600;
  margin-top: 4px;
  display: inline-block;
}
.apc-watts-rec.ok     { background:#dcfce7; color:#166534; }
.apc-watts-rec.warn   { background:#fef3c7; color:#92400e; }
.apc-watts-rec.insuf  { background:#fee2e2; color:#991b1b; }

/* RESPONSIVE */
@media (max-width: 820px) {
  .apc-wrapper { flex-direction: column; }
  .apc-sidebar { width: 100%; position: static; order: -1; }
}
@media (max-width: 500px) {
  .apc-grid { grid-template-columns: 1fr 1fr; padding: 12px 14px; }
  .apc-panel-head { padding: 14px 16px; }
  .apc-search-wrap { padding: 10px 14px; }
  .apc-header h1 { font-size: 1.4rem; }
}
</style>

<!-- HTML -->
<div id="armador-pc">

  <div class="apc-header">
    <h1>🖥️ Armá tu PC</h1>
    <p>Elegí cada componente y lo sumamos al carrito de una sola vez</p>
  </div>

  <div class="apc-wrapper">

    <!-- Panel izquierdo -->
    <div class="apc-main">
      <div class="apc-steps" id="apcSteps"></div>

      <div class="apc-panel">
        <div class="apc-panel-head">
          <div class="apc-panel-title" id="apcTitle"></div>
          <button class="apc-skip-btn" id="apcSkip" onclick="APC.skip()">Omitir</button>
        </div>
        <div class="apc-search-wrap">
          <input id="apcSearch" class="apc-search" type="text"
                 placeholder="Buscar..." oninput="APC.search(this.value)">
        </div>
        <div class="apc-grid" id="apcGrid"></div>
      </div>
    </div>

    <!-- Sidebar -->
    <div class="apc-sidebar">
      <div class="apc-sum-card">
        <div class="apc-sum-head">
          <h3>Tu configuración</h3>
          <div class="apc-sum-subtitle" id="apcSubtitle">0 componentes</div>
        </div>
        <div class="apc-sum-body" id="apcSumBody"></div>
        <div class="apc-watts-wrap" id="apcWattsWrap" style="display:none">
          <div class="apc-watts-title">⚡ Consumo estimado del sistema</div>
          <div class="apc-watts-bar-bg"><div class="apc-watts-bar-fill" id="apcWattsBar"></div></div>
          <div class="apc-watts-row">
            <span class="apc-watts-lbl">Consumo aprox.</span>
            <span class="apc-watts-val" id="apcWattsVal">0 W</span>
          </div>
          <div class="apc-watts-row">
            <span class="apc-watts-lbl">Fuente recomendada</span>
            <span class="apc-watts-val" id="apcWattsRec">—</span>
          </div>
          <div id="apcWattsPsuAlert" style="margin-bottom:8px"></div>
        </div>
        <div class="apc-compat" id="apcCompat"></div>
        <div class="apc-total-wrap">
          <div class="apc-total-block apc-total-transfer">
            <div class="apc-total-lbl">Transferencia</div>
            <div class="apc-total-amt" id="apcTotalTransfer">$0</div>
          </div>
          <div class="apc-total-block apc-total-card">
            <div class="apc-total-lbl">Tarjeta / Cuotas</div>
            <div class="apc-total-amt" id="apcTotalCard">$0</div>
          </div>
        </div>
        <div class="apc-cta">
          <button class="apc-btn-cart" id="apcBtnCart" onclick="APC.addAll()" disabled>
            🛒 Agregar todo al carrito
          </button>
          <button class="apc-btn-reset" onclick="APC.reset()">Empezar de nuevo</button>
        </div>
      </div>
    </div>

  </div><!-- /.apc-wrapper -->

  <!-- Modal -->
  <div class="apc-overlay" id="apcOverlay">
    <div class="apc-modal">
      <div class="apc-modal-ico">🎉</div>
      <h2>¡Todo listo!</h2>
      <p>Los componentes fueron agregados al carrito. Podés seguir comprando o ir al checkout.</p>
      <div class="apc-modal-btns">
        <a href="/checkout">Ir al carrito</a>
        <button onclick="APC.closeModal()">Seguir armando</button>
      </div>
    </div>
  </div>

</div><!-- /#armador-pc -->

<script>
(function () {
'use strict';

/* =====================================================
   CONFIGURACIÓN — COMPLETAR ANTES DE PUBLICAR
   Encontrás los IDs en: Tiendanube > Categorías > URL
   Ejemplo: /admin/categories/123456 → id: 123456
   ===================================================== */
var CFG = {
  storeId:  '6990490',
  apiToken: 'a197bf0049d32f7dc2689e69653f0ab2ea8e9d93',
  cats: {
    cpu:      { id: 36289644, name: 'Procesador',        icon: '⚙️',  req: true  },
    mother:   { id: 36289548, name: 'Placa Madre',        icon: '🔌',  req: true  },
    ram:      { id: 36289520, name: 'Memoria RAM',        icon: '💾',  req: true,  multi: true },
    storage:  { id: 36285772, name: 'Almacenamiento',     icon: '💿',  req: true,  multi: true },
    gpu:      { id: 36289624, name: 'Tarjeta de Video',   icon: '🎮',  req: false },
    cooling:  { id: 36289658, name: 'Refrigeración',      icon: '❄️',  req: false },
    psu:      { id: 36289429, name: 'Fuente de Poder',    icon: '⚡',  req: true  },
    case_:    { id: 36289440, name: 'Gabinete',           icon: '🖥️',  req: true  },
    os:       { id: 36289670, name: 'Sistema Operativo',  icon: '🪟',  req: false },
  },

  /* Nombre exacto del atributo en Tiendanube para el socket y tipo de RAM.
     Si tus productos no tienen estos atributos, la compatibilidad se omite. */
  attrSocket: 'Socket',
  attrRam:    'Tipo de RAM',

  /* Reglas socket CPU → sockets compatibles en la motherboard */
  socketRules: {
    'AM4':    ['AM4'],
    'AM5':    ['AM5'],
    'LGA1700':['LGA1700'],
    'LGA1851':['LGA1851'],
    'LGA1200':['LGA1200'],
  },

  /* Recargo tarjeta sobre precio transferencia (%) */
  surcharge: 33,

  /* Tipo de RAM que requiere cada socket */
  ramSocket: {
    'AM4':    'DDR4',
    'AM5':    'DDR5',
    'LGA1200':'DDR4',
    'LGA1700':'DDR4',
    'LGA1851':'DDR5',
  },
};

/* =====================================================
   ICONOS SVG (estilo línea)
   ===================================================== */
var ICONS = {
  cpu: '<svg viewBox="0 0 32 32" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><rect x="9" y="9" width="14" height="14" rx="1.5"/><rect x="12" y="12" width="8" height="8" rx="0.5"/><line x1="12" y1="9" x2="12" y2="5"/><line x1="16" y1="9" x2="16" y2="5"/><line x1="20" y1="9" x2="20" y2="5"/><line x1="12" y1="23" x2="12" y2="27"/><line x1="16" y1="23" x2="16" y2="27"/><line x1="20" y1="23" x2="20" y2="27"/><line x1="9" y1="12" x2="5" y2="12"/><line x1="9" y1="16" x2="5" y2="16"/><line x1="9" y1="20" x2="5" y2="20"/><line x1="23" y1="12" x2="27" y2="12"/><line x1="23" y1="16" x2="27" y2="16"/><line x1="23" y1="20" x2="27" y2="20"/></svg>',
  mother: '<svg viewBox="0 0 32 32" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="26" height="26" rx="2"/><rect x="6" y="6" width="8" height="8" rx="1"/><rect x="18" y="6" width="3" height="12" rx="0.5"/><rect x="23" y="6" width="3" height="12" rx="0.5"/><rect x="6" y="19" width="20" height="3" rx="0.5"/><rect x="6" y="24" width="20" height="2.5" rx="0.5"/></svg>',
  ram: '<svg viewBox="0 0 32 32" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="14" width="26" height="9" rx="1"/><line x1="15" y1="14" x2="15" y2="18"/><rect x="5" y="10" width="3" height="4" rx="0.4"/><rect x="10" y="10" width="3" height="4" rx="0.4"/><rect x="15" y="10" width="3" height="4" rx="0.4"/><rect x="20" y="10" width="3" height="4" rx="0.4"/><rect x="25" y="10" width="2.5" height="4" rx="0.4"/></svg>',
  storage: '<svg viewBox="0 0 32 32" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><rect x="5" y="4" width="22" height="24" rx="2"/><circle cx="16" cy="16" r="6"/><circle cx="16" cy="16" r="2"/><line x1="20.5" y1="11.5" x2="23" y2="9"/><circle cx="23.5" cy="8.5" r="1"/></svg>',
  gpu: '<svg viewBox="0 0 32 32" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="10" width="28" height="14" rx="2"/><circle cx="11" cy="17" r="4"/><circle cx="11" cy="17" r="1.5"/><circle cx="22" cy="17" r="4"/><circle cx="22" cy="17" r="1.5"/><rect x="2" y="8" width="5" height="3" rx="0.8"/><line x1="6" y1="24" x2="6" y2="27"/><line x1="10" y1="24" x2="10" y2="27"/><line x1="14" y1="24" x2="14" y2="27"/></svg>',
  psu: '<svg viewBox="0 0 32 32" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="7" width="26" height="18" rx="2"/><circle cx="12" cy="16" r="5"/><circle cx="12" cy="16" r="2"/><line x1="12" y1="11" x2="12" y2="13"/><line x1="12" y1="19" x2="12" y2="21"/><line x1="7" y1="16" x2="9" y2="16"/><line x1="15" y1="16" x2="17" y2="16"/><line x1="20" y1="12" x2="28" y2="12"/><line x1="20" y1="16" x2="28" y2="16"/><line x1="20" y1="20" x2="28" y2="20"/></svg>',
  case_: '<svg viewBox="0 0 32 32" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><rect x="9" y="2" width="14" height="28" rx="2"/><circle cx="16" cy="8" r="2"/><rect x="12" y="14" width="8" height="2" rx="0.4"/><rect x="12" y="18" width="8" height="2" rx="0.4"/><rect x="12" y="22" width="8" height="2" rx="0.4"/></svg>',
  cooling: '<svg viewBox="0 0 32 32" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><rect x="8" y="17" width="16" height="5" rx="1"/><line x1="11" y1="17" x2="11" y2="7"/><line x1="14" y1="17" x2="14" y2="7"/><line x1="17" y1="17" x2="17" y2="7"/><line x1="20" y1="17" x2="20" y2="7"/><line x1="8" y1="9" x2="24" y2="9"/><line x1="8" y1="7" x2="24" y2="7"/><circle cx="16" cy="27" r="4"/><circle cx="16" cy="27" r="1.5"/></svg>',
  os: '<svg viewBox="0 0 32 32" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round"><rect x="4" y="5" width="24" height="17" rx="2"/><line x1="16" y1="22" x2="16" y2="26"/><line x1="11" y1="26" x2="21" y2="26"/><rect x="8" y="9" width="6" height="5" rx="0.6"/><rect x="16" y="9" width="6" height="5" rx="0.6"/><rect x="8" y="16" width="6" height="4" rx="0.6"/><rect x="16" y="16" width="6" height="4" rx="0.6"/></svg>',
};

function ico(key, size) {
  var svg = ICONS[key] || ICONS['cpu'];
  return '<span class="apc-ico" style="width:' + (size||20) + 'px;height:' + (size||20) + 'px">' + svg + '</span>';
}

/* =====================================================
   CONSUMO EN WATTS
   ===================================================== */
var WATTS = {
  cpu: function (p) {
    var n = p.name.toLowerCase();
    if (/ryzen 9|core i9|threadripper/.test(n)) return 170;
    if (/ryzen 7|core i7/.test(n))              return 105;
    if (/ryzen 5|core i5/.test(n))              return 65;
    if (/ryzen 3|core i3/.test(n))              return 58;
    return 65;
  },
  gpu: function (p) {
    var n = p.name.toLowerCase();
    if (/4090/.test(n))              return 450;
    if (/4080/.test(n))              return 320;
    if (/4070 ti|4070ti/.test(n))   return 285;
    if (/4070/.test(n))              return 200;
    if (/4060 ti|4060ti/.test(n))   return 160;
    if (/4060/.test(n))              return 115;
    if (/3090/.test(n))              return 350;
    if (/3080/.test(n))              return 320;
    if (/3070/.test(n))              return 220;
    if (/3060/.test(n))              return 170;
    if (/7900 xtx|7900 xt/.test(n)) return 355;
    if (/7900/.test(n))              return 300;
    if (/7800 xt/.test(n))           return 263;
    if (/7700 xt/.test(n))           return 245;
    if (/7600/.test(n))              return 165;
    if (/6800 xt|6900/.test(n))     return 300;
    if (/6800/.test(n))              return 250;
    if (/6700 xt/.test(n))           return 230;
    if (/6700/.test(n))              return 175;
    return 150;
  },
  ram: function (p, qty) {
    var t = (attr(p, CFG.attrRam) || '').toLowerCase();
    return (t.indexOf('ddr5') !== -1 ? 7 : 5) * qty;
  },
  storage: function (p, qty) {
    var n = p.name.toLowerCase();
    if (/nvme|m\.2/.test(n)) return 7 * qty;
    if (/ssd/.test(n))       return 4 * qty;
    return 10 * qty; /* HDD */
  },
  mother: 50,
  psu:    0,
  case_:  15,
  cooling: function (p) {
    var n = p.name.toLowerCase();
    /* AIO / líquida: bomba + radiador fans */
    if (/aio|líquid|liquid|kraken|corsair h|nzxt k|arctic liquid|240|280|360/.test(n)) return 18;
    return 8; /* cooler air */
  },
  os:     0,
};

function estimateWatts() {
  var total = 20; /* overhead base */
  Object.keys(CFG.cats).forEach(function (k) {
    selArr(k).forEach(function (item) {
      var fn = WATTS[k];
      if (fn === undefined) return;
      total += (typeof fn === 'function') ? fn(item.product, item.qty) : fn;
    });
  });
  return total;
}

function recommendedPSU(w) {
  var needed = Math.ceil(w * 1.3);
  var sizes = [450, 550, 650, 750, 850, 1000, 1200];
  for (var i = 0; i < sizes.length; i++) { if (sizes[i] >= needed) return sizes[i]; }
  return 1200;
}

function parsePSUWatts(p) {
  var m = (p.name || '').match(/(\d{3,4})\s*[Ww]/);
  return m ? parseInt(m[1]) : 0;
}

function renderWatts() {
  var wrap = $('apcWattsWrap');
  var watts = estimateWatts();
  if (watts <= 20) { wrap.style.display = 'none'; return; }
  wrap.style.display = '';

  var rec    = recommendedPSU(watts);
  var psuSel = S.sel['psu'];
  var psuW   = psuSel ? parsePSUWatts(psuSel) : 0;

  /* Barra: 100% = 1000W */
  var pct  = Math.min(Math.round(watts / 1000 * 100), 100);
  var bar  = $('apcWattsBar');
  bar.style.width = pct + '%';
  bar.className = 'apc-watts-bar-fill' + (pct > 80 ? ' danger' : pct > 60 ? ' warn' : '');

  $('apcWattsVal').textContent = '~' + watts + ' W';
  $('apcWattsRec').textContent = rec + ' W';

  /* Alerta sobre la fuente seleccionada */
  var alertEl = $('apcWattsPsuAlert');
  if (psuSel) {
    if (psuW >= rec) {
      alertEl.innerHTML = '<span class="apc-watts-rec ok">✅ ' + psuW + 'W — Fuente suficiente</span>';
    } else if (psuW > 0) {
      alertEl.innerHTML = '<span class="apc-watts-rec insuf">⚠️ ' + psuW + 'W insuficiente — recomendada ' + rec + 'W</span>';
    } else {
      alertEl.innerHTML = '';
    }
  } else {
    alertEl.innerHTML = '<span class="apc-watts-rec warn">Seleccioná una fuente de ' + rec + 'W o más</span>';
  }
}

/* =====================================================
   ESTADO
   ===================================================== */
var S = {
  step:    Object.keys(CFG.cats)[0],
  sel:     {},
  cache:   {},
  query:   '',
  busy:    false,
  mode:    'transfer', /* 'transfer' | 'card' */
};

/* =====================================================
   HELPERS
   ===================================================== */
function $(id) { return document.getElementById(id); }

function fmt(n) {
  return '$' + parseFloat(n || 0).toLocaleString('es-AR', {
    minimumFractionDigits: 0, maximumFractionDigits: 0
  });
}

function price(p) {
  if (p.price) return parseFloat(p.price);
  if (p.variants && p.variants[0]) return parseFloat(p.variants[0].price || 0);
  return 0;
}

function img(p) {
  if (!p.images || !p.images.length) return null;
  var i = p.images[0];
  return i.src || i.url || (typeof i === 'string' ? i : null);
}

function variant(p) {
  return (p.variants && p.variants[0]) ? p.variants[0].id : null;
}

function attr(p, name) {
  if (!p.attributes) return null;
  for (var i = 0; i < p.attributes.length; i++) {
    if ((p.attributes[i].name || '').toLowerCase() === name.toLowerCase())
      return p.attributes[i].value || p.attributes[i].values || null;
  }
  return null;
}

function cardPrice(p) {
  return Math.round(price(p) * (1 + CFG.surcharge / 100));
}

function activePrice(p) {
  return S.mode === 'card' ? cardPrice(p) : price(p);
}

function isMulti(key) { return !!CFG.cats[key].multi; }

/* Array {product, qty} — uniforme para multi y single */
function selArr(key) {
  var v = S.sel[key];
  if (!v) return [];
  if (isMulti(key)) return v;
  return [{ product: v, qty: 1 }];
}

/* Cantidad de un producto en una categoría multi */
function selQty(key, productId) {
  if (!isMulti(key) || !S.sel[key]) return 0;
  var found = S.sel[key].filter(function (i) { return i.product.id === productId; })[0];
  return found ? found.qty : 0;
}

/* Total de una categoría según modo de precio activo */
function catTotal(key) {
  return selArr(key).reduce(function (s, i) { return s + activePrice(i.product) * i.qty; }, 0);
}

/* =====================================================
   MODO DEMO — se activa automáticamente en localhost.
   Al publicar en Tiendanube usa la API real.
   ===================================================== */
var DEMO = (location.hostname === 'localhost' || location.hostname === '127.0.0.1' || location.protocol === 'file:');

var MOCK = {
  cpu: [
    { id: 1, name: 'AMD Ryzen 5 5600X 6 Core 3.7GHz AM4', price: '89999', variants: [{id: 101}], images: [], attributes: [{name:'Socket',value:'AM4'}] },
    { id: 2, name: 'AMD Ryzen 7 7700X 8 Core 4.5GHz AM5', price: '149999', variants: [{id: 102}], images: [], attributes: [{name:'Socket',value:'AM5'}] },
    { id: 3, name: 'Intel Core i5-12400F 6 Core 2.5GHz LGA1700', price: '79999', variants: [{id: 103}], images: [], attributes: [{name:'Socket',value:'LGA1700'}] },
    { id: 4, name: 'Intel Core i7-13700K 16 Core LGA1700', price: '189999', variants: [{id: 104}], images: [], attributes: [{name:'Socket',value:'LGA1700'}] },
  ],
  mother: [
    { id: 10, name: 'ASUS PRIME B550M-A Wi-Fi — AMD AM4 DDR4', price: '69999', variants: [{id: 110}], images: [], attributes: [{name:'Socket',value:'AM4'}] },
    { id: 11, name: 'MSI MAG B650 Tomahawk WiFi — AMD AM5 DDR5', price: '129999', variants: [{id: 111}], images: [], attributes: [{name:'Socket',value:'AM5'}] },
    { id: 12, name: 'Gigabyte B660M DS3H AX — Intel LGA1700 DDR4', price: '64999', variants: [{id: 112}], images: [], attributes: [{name:'Socket',value:'LGA1700'}] },
    { id: 13, name: 'ASUS ROG STRIX Z790-H Gaming — Intel LGA1700', price: '219999', variants: [{id: 113}], images: [], attributes: [{name:'Socket',value:'LGA1700'}] },
  ],
  ram: [
    { id: 20, name: 'Kingston Fury Beast DDR4 16GB (2x8) 3200MHz', price: '29999', variants: [{id: 120}], images: [], attributes: [{name:'Tipo de RAM',value:'DDR4'}] },
    { id: 21, name: 'Corsair Vengeance DDR4 32GB (2x16) 3600MHz', price: '54999', variants: [{id: 121}], images: [], attributes: [{name:'Tipo de RAM',value:'DDR4'}] },
    { id: 22, name: 'G.Skill Trident Z5 DDR5 32GB (2x16) 6000MHz', price: '89999', variants: [{id: 122}], images: [], attributes: [{name:'Tipo de RAM',value:'DDR5'}] },
    { id: 23, name: 'Kingston Fury Beast DDR5 16GB (2x8) 5200MHz', price: '49999', variants: [{id: 123}], images: [], attributes: [{name:'Tipo de RAM',value:'DDR5'}] },
  ],
  storage: [
    { id: 30, name: 'SSD Samsung 870 EVO 500GB SATA', price: '34999', variants: [{id: 130}], images: [] },
    { id: 31, name: 'SSD Kingston NV2 1TB NVMe M.2', price: '44999', variants: [{id: 131}], images: [] },
    { id: 32, name: 'SSD WD Black SN850X 1TB NVMe Gen4', price: '89999', variants: [{id: 132}], images: [] },
    { id: 33, name: 'HDD Seagate Barracuda 2TB 7200RPM SATA', price: '24999', variants: [{id: 133}], images: [] },
  ],
  gpu: [
    { id: 40, name: 'NVIDIA GeForce RTX 4060 8GB GDDR6', price: '259999', variants: [{id: 140}], images: [] },
    { id: 41, name: 'NVIDIA GeForce RTX 4070 12GB GDDR6X', price: '449999', variants: [{id: 141}], images: [] },
    { id: 42, name: 'AMD Radeon RX 7600 8GB GDDR6', price: '209999', variants: [{id: 142}], images: [] },
    { id: 43, name: 'AMD Radeon RX 7700 XT 12GB GDDR6', price: '319999', variants: [{id: 143}], images: [] },
  ],
  psu: [
    { id: 50, name: 'Corsair CV550 550W 80+ Bronze', price: '34999', variants: [{id: 150}], images: [] },
    { id: 51, name: 'EVGA SuperNOVA 650 G6 80+ Gold Modular', price: '64999', variants: [{id: 151}], images: [] },
    { id: 52, name: 'Seasonic Focus GX-850 850W 80+ Gold', price: '99999', variants: [{id: 152}], images: [] },
  ],
  case_: [
    { id: 60, name: 'Cooler Master MasterBox Q300L Micro ATX', price: '29999', variants: [{id: 160}], images: [] },
    { id: 61, name: 'NZXT H510 Flow Mid Tower ATX', price: '69999', variants: [{id: 161}], images: [] },
    { id: 62, name: 'Lian Li Lancool 216 RGB ATX', price: '89999', variants: [{id: 162}], images: [] },
  ],
  cooling: [
    { id: 70, name: 'Cooler Master Hyper 212 Black Edition', price: '19999', variants: [{id: 170}], images: [] },
    { id: 71, name: 'Noctua NH-D15 Dual Torre 140mm', price: '54999', variants: [{id: 171}], images: [] },
    { id: 72, name: 'NZXT Kraken 240mm AIO Líquida RGB', price: '89999', variants: [{id: 172}], images: [] },
  ],
  os: [
    { id: 80, name: 'Microsoft Windows 11 Home 64-bit OEM', price: '44999', variants: [{id: 180}], images: [] },
    { id: 81, name: 'Microsoft Windows 11 Pro 64-bit OEM', price: '64999', variants: [{id: 181}], images: [] },
    { id: 82, name: 'Ubuntu Desktop 24.04 LTS (Gratis)', price: '0', variants: [{id: 182}], images: [] },
  ],
};

/* =====================================================
   API
   ===================================================== */
function fetchCat(catId) {
  /* En modo demo devuelve datos de ejemplo */
  if (DEMO) {
    var key = Object.keys(CFG.cats).find(function(k) { return CFG.cats[k].id === catId; });
    return Promise.resolve(MOCK[key] || []);
  }
  /* En producción llama directo a la API de Tiendanube con el token */
  var url = 'https://api.tiendanube.com/v1/' + CFG.storeId + '/products?category_id=' + catId + '&per_page=50';
  return fetch(url, {
    headers: {
      'Authentication': 'bearer ' + CFG.apiToken,
      'User-Agent': 'IntegradosArgentinos/1.0 (integradosargentinos@gmail.com)',
    }
  })
    .then(function (r) { return r.ok ? r.json() : []; })
    .then(function (d) {
      if (Array.isArray(d)) return d;
      return d.products || d.results || [];
    })
    .catch(function () { return []; });
}

function cartAdd(productId, variantId, qty) {
  qty = qty || 1;
  var body = JSON.stringify({ product_id: productId, variation_id: variantId, quantity: qty });
  return fetch('/cart/items', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json', 'X-Requested-With': 'XMLHttpRequest' },
    body: body,
  }).then(function (r) {
    if (!r.ok) {
      var fb = 'add-to-cart=' + productId + '&quantity=' + qty + (variantId ? '&variation=' + variantId : '');
      return fetch('/checkout/add', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded', 'X-Requested-With': 'XMLHttpRequest' },
        body: fb,
      });
    }
    return r;
  });
}

/* =====================================================
   COMPATIBILIDAD
   ===================================================== */
var Compat = {
  cpuSocket: function () {
    var c = S.sel['cpu'];
    return c ? attr(c, CFG.attrSocket) : null;
  },

  ok: function (product, key) {
    var sock = Compat.cpuSocket();
    if (!sock) return true;

    if (key === 'mother') {
      var ms = attr(product, CFG.attrSocket);
      if (!ms) return true;
      return (CFG.socketRules[sock] || []).some(function (s) {
        return ms.toLowerCase().indexOf(s.toLowerCase()) !== -1;
      });
    }

    if (key === 'ram') {
      var req = CFG.ramSocket[sock];
      if (!req) return true;
      var rt = attr(product, CFG.attrRam);
      if (!rt) return true;
      return rt.toLowerCase().indexOf(req.toLowerCase()) !== -1;
    }

    return true;
  },

  status: function () {
    var issues = [];
    var cpu = S.sel['cpu'], mb = S.sel['mother'];
    /* Para RAM multi, tomar el primer item seleccionado */
    var ramFirst = selArr('ram')[0];
    var ram = ramFirst ? ramFirst.product : null;

    if (cpu && mb) {
      var cs = attr(cpu, CFG.attrSocket), ms = attr(mb, CFG.attrSocket);
      if (cs && ms) {
        var ok = (CFG.socketRules[cs] || []).some(function (s) {
          return ms.toLowerCase().indexOf(s.toLowerCase()) !== -1;
        });
        if (!ok) issues.push('Socket CPU (' + cs + ') ≠ Placa madre (' + ms + ')');
      }
    }

    if (cpu && ram) {
      var cs2 = attr(cpu, CFG.attrSocket), req = CFG.ramSocket[cs2];
      var rt = attr(ram, CFG.attrRam);
      if (cs2 && req && rt && rt.toLowerCase().indexOf(req.toLowerCase()) === -1)
        issues.push('RAM (' + rt + ') incompatible — requiere ' + req);
    }

    return issues;
  },
};

/* =====================================================
   RENDER
   ===================================================== */
var R = {
  all: function () { R.steps(); R.header(); R.grid(); R.summary(); },

  steps: function () {
    var keys = Object.keys(CFG.cats), html = '';
    keys.forEach(function (k) {
      var c = CFG.cats[k];
      var isDone = isMulti(k) ? (S.sel[k] && S.sel[k].length > 0) : !!S.sel[k];
      var cls = 'apc-step' + (k === S.step ? ' active' : '') + (isDone ? ' done' : '');
      html += '<button class="' + cls + '" onclick="APC.go(\'' + k + '\')">'
            + ico(k, 16) + ' ' + c.name
            + '<span class="apc-step-check"> ✓</span>'
            + '</button>';
    });
    $('apcSteps').innerHTML = html;
  },

  header: function () {
    var c = CFG.cats[S.step];
    var multiHint = isMulti(S.step) ? ' <span class="apc-badge-multi">Podés elegir varios</span>' : '';
    $('apcTitle').innerHTML = ico(S.step, 20) + ' ' + c.name
      + (!c.req ? ' <span class="apc-badge-opt">Opcional</span>' : '')
      + multiHint;
    $('apcSkip').style.display = c.req ? 'none' : '';
    $('apcSearch').placeholder = 'Buscar ' + c.name.toLowerCase() + '...';
    $('apcSearch').value = '';
    S.query = '';
  },

  grid: function () {
    var g = $('apcGrid');
    if (S.busy) { g.innerHTML = '<div class="apc-loading"><div class="apc-spinner"></div>Cargando...</div>'; return; }

    var prods = S.cache[S.step] || [];
    var q = S.query.toLowerCase();
    if (q) prods = prods.filter(function (p) { return p.name.toLowerCase().indexOf(q) !== -1; });

    if (!prods.length) {
      var msg = CFG.cats[S.step].id
        ? (q ? 'Sin resultados para "' + q + '"' : 'Sin productos en esta categoría')
        : '⚠️ ID de categoría no configurado. Editá el código para agregar el ID.';
      g.innerHTML = '<div class="apc-empty">' + CFG.cats[S.step].icon + '<br>' + msg + '</div>';
      return;
    }

    var multi = isMulti(S.step);
    var sel   = S.sel[S.step];
    var html  = '';

    prods.forEach(function (p) {
      var qty   = multi ? selQty(S.step, p.id) : 0;
      var isSel = multi ? (qty > 0) : (sel && sel.id === p.id);
      var isInc = !Compat.ok(p, S.step);
      var src   = img(p);
      var cls   = 'apc-card' + (isSel ? ' apc-selected' : '') + (isInc ? ' apc-incompat' : '');
      var click = isInc ? '' : 'onclick="APC.pick(\'' + S.step + '\',' + p.id + ')"';

      html += '<div class="' + cls + '" ' + click + '>';
      /* Badge: número para multi, ✓ para single */
      html += multi
        ? '<div class="apc-badge-sel">' + (qty || '') + '</div>'
        : '<div class="apc-badge-sel">✓</div>';
      html += '<div class="apc-badge-incompat">Incompatible</div>';
      html += src
        ? '<img class="apc-card-img" src="' + src + '" alt="" loading="lazy">'
        : '<div class="apc-card-img-ph">' + ico(S.step, 56) + '</div>';
      html += '<div class="apc-card-body"><div class="apc-card-name">' + p.name + '</div>'
            + '<div class="apc-price-transfer">'
            +   '<div class="apc-card-price">' + fmt(price(p)) + '</div>'
            +   '<div class="apc-price-transfer-lbl">con Transferencia o depósito</div>'
            + '</div>'
            + '<div class="apc-price-card">Tarjeta: <strong>' + fmt(cardPrice(p)) + '</strong></div>'
            + '</div>';
      /* Controles +/− solo para multi cuando ya está seleccionado */
      if (multi && isSel) {
        html += '<div class="apc-qty-ctrl" onclick="event.stopPropagation()">'
              + '<button onclick="APC.decrement(\'' + S.step + '\',' + p.id + ')">−</button>'
              + '<span>×' + qty + '</span>'
              + '<button onclick="APC.pick(\'' + S.step + '\',' + p.id + ')">+</button>'
              + '</div>';
      }
      html += '</div>';
    });

    /* Botón "Continuar" al pie para pasos multi */
    var nextHtml = '';
    if (multi) {
      var hasAny = S.sel[S.step] && S.sel[S.step].length > 0;
      nextHtml = '<div class="apc-next-wrap">'
               + '<button class="apc-next-btn" onclick="APC.next()">'
               + (hasAny ? 'Continuar →' : 'Omitir este paso →')
               + '</button></div>';
    }
    g.innerHTML = html;
    /* Insertar botón después del grid */
    var nextEl = $('apcNextWrap');
    if (nextEl) nextEl.outerHTML = nextHtml || '';
    else if (nextHtml) g.insertAdjacentHTML('afterend', nextHtml.replace('id=""', 'id="apcNextWrap"'));
    if (nextHtml) {
      var nw = document.querySelector('.apc-next-wrap');
      if (nw) nw.id = 'apcNextWrap';
    }
  },

  summary: function () {
    var keys  = Object.keys(CFG.cats);
    var totalTransfer = 0, totalCard = 0, count = 0, html = '';

    keys.forEach(function (k) {
      var c     = CFG.cats[k];
      var items = selArr(k);

      if (items.length === 0) {
        /* Sin selección */
        html += '<div class="apc-sum-item">'
              + '<span class="apc-sum-ico">' + ico(k, 16) + '</span>'
              + '<div class="apc-sum-info"><div class="apc-sum-cat">' + c.name + '</div>'
              + '<div class="apc-sum-name apc-sum-empty">No seleccionado</div></div>'
              + '</div>';
      } else {
        items.forEach(function (item, idx) {
          var pr = activePrice(item.product) * item.qty;
          totalTransfer += price(item.product) * item.qty;
          totalCard     += cardPrice(item.product) * item.qty;
          count++;
          var qtyLabel = item.qty > 1 ? ' <span style="color:var(--apc-muted);font-weight:400">×' + item.qty + '</span>' : '';
          html += '<div class="apc-sum-item">';
          /* Ícono solo en el primer item de la categoría */
          html += '<span class="apc-sum-ico">' + (idx === 0 ? ico(k, 16) : '') + '</span>';
          html += '<div class="apc-sum-info">';
          if (idx === 0) html += '<div class="apc-sum-cat">' + c.name + '</div>';
          html += '<div class="apc-sum-name">' + item.product.name + qtyLabel + '</div>';
          html += '</div>';
          html += '<span class="apc-sum-price">' + fmt(pr) + '</span>';
          html += '<button class="apc-sum-del" onclick="APC.removeItem(\'' + k + '\',' + item.product.id + ')" title="Quitar">×</button>';
          html += '</div>';
        });
      }
    });

    $('apcSumBody').innerHTML = html;
    $('apcTotalTransfer').textContent = fmt(totalTransfer);
    $('apcTotalCard').textContent     = fmt(totalCard);
    $('apcSubtitle').textContent = count + ' componente' + (count !== 1 ? 's' : '') + ' seleccionado' + (count !== 1 ? 's' : '');

    /* Botón carrito: requiere todos los obligatorios */
    var allReq = keys.every(function (k) {
      if (!CFG.cats[k].req) return true;
      return isMulti(k) ? (S.sel[k] && S.sel[k].length > 0) : !!S.sel[k];
    });
    $('apcBtnCart').disabled = !allReq || count === 0;

    /* Watts */
    renderWatts();

    /* Compatibilidad */
    var issues = Compat.status();
    var el = $('apcCompat');
    if (issues.length) {
      el.innerHTML = '<div class="apc-compat-err">⚠️ ' + issues.join('<br>⚠️ ') + '</div>';
      el.className = 'apc-compat show';
    } else if (count >= 2) {
      el.innerHTML = '<div class="apc-compat-ok">✅ Componentes compatibles</div>';
      el.className = 'apc-compat show';
    } else {
      el.className = 'apc-compat';
    }
  },
};

/* =====================================================
   CONTROLADOR PÚBLICO
   ===================================================== */
window.APC = {
  init: function () { APC.go(S.step); R.summary(); },

  go: function (key) {
    S.step = key;
    R.steps();
    R.header();

    if (S.cache[key] !== undefined) { R.grid(); return; }

    /* Cargar desde API */
    S.busy = true;
    R.grid();
    fetchCat(CFG.cats[key].id).then(function (prods) {
      S.cache[key] = prods;
      S.busy = false;
      if (S.step === key) R.grid();
    });
  },

  pick: function (key, productId) {
    var prods = S.cache[key] || [];
    var p = prods.filter(function (x) { return x.id === productId; })[0];
    if (!p) return;

    if (isMulti(key)) {
      if (!S.sel[key]) S.sel[key] = [];
      var existing = S.sel[key].filter(function (i) { return i.product.id === productId; })[0];
      if (existing) { existing.qty++; } else { S.sel[key].push({ product: p, qty: 1 }); }
      R.grid(); R.steps(); R.summary();
    } else {
      S.sel[key] = p;
      R.grid(); R.steps(); R.summary();
      var keys = Object.keys(CFG.cats), idx = keys.indexOf(key);
      if (idx < keys.length - 1) {
        setTimeout(function () { APC.go(keys[idx + 1]); }, 380);
      }
    }
  },

  decrement: function (key, productId) {
    if (!S.sel[key]) return;
    var arr = S.sel[key];
    for (var i = 0; i < arr.length; i++) {
      if (arr[i].product.id === productId) {
        arr[i].qty--;
        if (arr[i].qty <= 0) {
          arr.splice(i, 1);
          if (arr.length === 0) delete S.sel[key];
        }
        break;
      }
    }
    R.grid(); R.steps(); R.summary();
  },

  removeItem: function (key, productId) {
    if (isMulti(key)) {
      APC.decrement(key, productId);
      /* Decrement baja de a uno; para quitar directamente eliminamos todo el item */
      if (S.sel[key]) {
        S.sel[key] = S.sel[key].filter(function (i) { return i.product.id !== productId; });
        if (S.sel[key].length === 0) delete S.sel[key];
      }
    } else {
      delete S.sel[key];
    }
    R.summary(); R.steps();
    if (S.step === key) R.grid();
  },

  remove: function (key) {
    delete S.sel[key];
    R.summary(); R.steps();
    if (S.step === key) R.grid();
  },

  next: function () {
    var keys = Object.keys(CFG.cats), idx = keys.indexOf(S.step);
    if (idx < keys.length - 1) APC.go(keys[idx + 1]);
  },

  setMode: function (mode) {
    S.mode = mode;
    /* Actualizar botones del toggle */
    var btns = document.querySelectorAll('.apc-price-toggle button');
    btns[0].className = mode === 'transfer' ? 'active' : '';
    btns[1].className = mode === 'card' ? 'active' : '';
    /* Re-renderizar grid y summary */
    R.grid();
    R.summary();
  },

  skip: function () {
    var keys = Object.keys(CFG.cats), idx = keys.indexOf(S.step);
    if (idx < keys.length - 1) APC.go(keys[idx + 1]);
  },

  search: function (q) { S.query = q; R.grid(); },

  addAll: function () {
    var btn = $('apcBtnCart');
    btn.disabled = true;
    btn.innerHTML = '<div class="apc-spinner" style="width:18px;height:18px;border-width:2px;border-color:rgba(255,255,255,.3);border-top-color:#fff;margin:0"></div> Agregando...';

    var toAdd = [];
    Object.keys(S.sel).forEach(function (k) {
      selArr(k).forEach(function (item) {
        toAdd.push({ product: item.product, qty: item.qty });
      });
    });
    Promise.all(toAdd.map(function (i) { return cartAdd(i.product.id, variant(i.product), i.qty); }))
      .then(function () {
        $('apcOverlay').classList.add('show');
        /* Actualizar widget carrito del tema si existe */
        if (window.LS && window.LS.Cart && typeof window.LS.Cart.update === 'function')
          window.LS.Cart.update();
      })
      .catch(function () { alert('Hubo un error al agregar al carrito. Intentá de nuevo.'); })
      .finally(function () {
        btn.disabled = false;
        btn.innerHTML = '🛒 Agregar todo al carrito';
      });
  },

  closeModal: function () { $('apcOverlay').classList.remove('show'); },

  reset: function () {
    if (!confirm('¿Empezar de nuevo? Se perderá la selección actual.')) return;
    S.sel = {};
    APC.go(Object.keys(CFG.cats)[0]);
    R.summary();
  },
};

/* Arrancar */
if (document.readyState === 'loading')
  document.addEventListener('DOMContentLoaded', APC.init);
else
  APC.init();

}());
</script>

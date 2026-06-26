{% comment %}PCBuilder v2 — todo inline, sin dependencia de CDN{% endcomment %}
<style>
/* ===== PCBuilder v2 ===== */
#pcb-app*{box-sizing:border-box;margin:0;padding:0}
#pcb-app{max-width:1200px;margin:0 auto;padding:32px 16px;font-family:-apple-system,BlinkMacSystemFont,'Segoe UI',Roboto,sans-serif}
#pcb-header{text-align:center;margin-bottom:36px}
#pcb-header h1{font-size:2rem;font-weight:800;color:#1a1a2e;margin-bottom:8px}
#pcb-header p{color:#6b7280;font-size:1rem}
#pcb-body{display:grid;grid-template-columns:1fr 300px;gap:24px;align-items:start}
@media(max-width:860px){#pcb-body{grid-template-columns:1fr}}

/* Slots */
#pcb-slots{}
.pcb-slot{display:flex;align-items:center;gap:14px;background:#fff;border:1.5px solid #e5e7eb;border-radius:12px;padding:14px 16px;margin-bottom:10px;transition:border-color .15s,box-shadow .15s}
.pcb-slot:hover{border-color:#6366f1;box-shadow:0 2px 8px rgba(99,102,241,.1)}
.pcb-slot.pcb-sel{border-color:#059669;background:#f0fdf4}
.pcb-slot.pcb-err{border-color:#dc2626;background:#fef2f2}
.pcb-slot-ico{width:44px;height:44px;flex-shrink:0;border-radius:10px;background:#f3f4f6;display:flex;align-items:center;justify-content:center;color:#9ca3af}
.pcb-slot.pcb-sel .pcb-slot-ico{background:#d1fae5;color:#059669}
.pcb-slot.pcb-err .pcb-slot-ico{background:#fee2e2;color:#dc2626}
.pcb-slot-info{flex:1;min-width:0}
.pcb-slot-cat{font-size:.7rem;text-transform:uppercase;letter-spacing:.06em;color:#9ca3af;margin-bottom:2px}
.pcb-slot-name{font-size:.85rem;font-weight:600;color:#111827;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
.pcb-slot-name.pcb-empty{color:#9ca3af;font-weight:400;font-style:italic}
.pcb-slot-price{font-size:.8rem;color:#059669;font-weight:700;margin-top:2px}
.pcb-slot-right{display:flex;align-items:center;gap:8px;flex-shrink:0}
.pcb-qty-group{display:flex;border:1px solid #e5e7eb;border-radius:8px;overflow:hidden}
.pcb-qty-btn{padding:5px 10px;font-size:.75rem;font-weight:600;border:none;background:#fff;color:#6b7280;cursor:pointer;transition:all .1s}
.pcb-qty-btn:hover{background:#f3f4f6}
.pcb-qty-btn.act{background:#6366f1;color:#fff}
.pcb-choose-btn{padding:8px 14px;background:#6366f1;color:#fff;border:none;border-radius:8px;font-size:.8rem;font-weight:700;cursor:pointer;white-space:nowrap;transition:background .15s}
.pcb-choose-btn:hover{background:#4f46e5}
.pcb-choose-btn.pcb-change{background:#f3f4f6;color:#374151}
.pcb-choose-btn.pcb-change:hover{background:#e5e7eb}
.pcb-rm-btn{width:30px;height:30px;border:none;background:none;color:#d1d5db;cursor:pointer;border-radius:6px;display:flex;align-items:center;justify-content:center;transition:color .1s,background .1s}
.pcb-rm-btn:hover{background:#fee2e2;color:#ef4444}

/* Sidebar summary */
#pcb-sidebar{position:sticky;top:20px}
#pcb-summary{background:#fff;border:1.5px solid #e5e7eb;border-radius:12px;padding:20px}
#pcb-summary h3{font-size:.95rem;font-weight:700;color:#111827;margin-bottom:14px;padding-bottom:12px;border-bottom:1px solid #f3f4f6}
.pcb-sum-item{display:flex;justify-content:space-between;align-items:flex-start;padding:5px 0;font-size:.78rem;border-bottom:1px solid #f9fafb}
.pcb-sum-item-name{color:#6b7280;flex:1;padding-right:8px;line-height:1.3}
.pcb-sum-item-price{color:#374151;font-weight:600;white-space:nowrap}
.pcb-sum-empty{color:#9ca3af;font-size:.8rem;text-align:center;padding:20px 0}
.pcb-total-row{display:flex;justify-content:space-between;align-items:center;margin-top:14px;padding-top:12px;border-top:1.5px solid #e5e7eb}
.pcb-total-lbl{font-size:.85rem;color:#6b7280}
.pcb-total-val{font-size:1.3rem;font-weight:800;color:#059669}
.pcb-card-note{font-size:.7rem;color:#9ca3af;text-align:right;margin-top:2px}
.pcb-compat-box{margin-top:12px;padding:10px 12px;border-radius:8px;font-size:.75rem;line-height:1.4}
.pcb-compat-box.ok{background:#d1fae5;color:#065f46}
.pcb-compat-box.warn{background:#fef3c7;color:#92400e}
.pcb-compat-box.err{background:#fee2e2;color:#991b1b}
.pcb-compat-box ul{padding-left:14px;margin-top:4px}
.pcb-compat-box li{margin-top:2px}
#pcb-cart-btn{width:100%;padding:13px;margin-top:14px;border-radius:10px;border:none;font-size:.95rem;font-weight:800;cursor:pointer;transition:all .2s;background:#6366f1;color:#fff}
#pcb-cart-btn:hover:not(:disabled){background:#4f46e5;transform:translateY(-1px)}
#pcb-cart-btn:disabled{background:#e5e7eb;color:#9ca3af;cursor:not-allowed;transform:none}

/* Modal overlay — data-open + !important gana sobre inline style de TN */
#pcb-overlay{display:none;position:fixed;inset:0;background:rgba(0,0,0,.75);z-index:2147483647;align-items:center;justify-content:center;padding:16px}
#pcb-overlay[data-open]{display:flex!important}
#pcb-modal-box{background:#fff;border-radius:16px;width:100%;max-width:820px;max-height:88vh;display:flex;flex-direction:column;box-shadow:0 25px 60px rgba(0,0,0,.3)}
#pcb-modal-head{display:flex;align-items:center;justify-content:space-between;padding:20px 24px 0;flex-shrink:0}
#pcb-modal-title{font-size:1.1rem;font-weight:800;color:#111827}
#pcb-modal-x{width:34px;height:34px;border-radius:50%;border:none;background:#f3f4f6;color:#6b7280;font-size:1.3rem;cursor:pointer;display:flex;align-items:center;justify-content:center;line-height:1;transition:all .1s}
#pcb-modal-x:hover{background:#e5e7eb;color:#111827}
#pcb-modal-search{padding:14px 24px 10px;flex-shrink:0}
#pcb-search{width:100%;padding:10px 14px;border:1.5px solid #e5e7eb;border-radius:9px;font-size:.9rem;color:#111827;outline:none;transition:border-color .15s}
#pcb-search:focus{border-color:#6366f1}
#pcb-modal-list{padding:0 24px 24px;overflow-y:auto;flex:1}
.pcb-prod{display:flex;align-items:center;gap:12px;padding:12px;border:1.5px solid #e5e7eb;border-radius:10px;margin-bottom:8px;cursor:pointer;transition:all .15s;background:#fff}
.pcb-prod:hover{border-color:#6366f1;background:#fafafa}
.pcb-prod.pcb-prod-cur{border-color:#059669;background:#f0fdf4}
.pcb-prod.pcb-prod-incompat{opacity:.55}
.pcb-prod.pcb-prod-nostock{opacity:.45;cursor:default}
.pcb-prod img{width:58px;height:58px;object-fit:contain;border-radius:6px;background:#f9fafb;flex-shrink:0}
.pcb-prod-noimg{width:58px;height:58px;border-radius:6px;background:#f3f4f6;flex-shrink:0;display:flex;align-items:center;justify-content:center;font-size:1.4rem}
.pcb-prod-info{flex:1;min-width:0}
.pcb-prod-name{font-size:.83rem;font-weight:600;color:#111827;line-height:1.3;margin-bottom:5px}
.pcb-prod-tags{display:flex;gap:6px;flex-wrap:wrap;align-items:center}
.pcb-tag{font-size:.65rem;padding:2px 7px;border-radius:99px;font-weight:600}
.pcb-tag-stock{background:#d1fae5;color:#065f46}
.pcb-tag-nostock{background:#fee2e2;color:#991b1b}
.pcb-tag-compat{background:#dbeafe;color:#1e40af}
.pcb-tag-incompat{background:#fee2e2;color:#991b1b}
.pcb-prod-prices{text-align:right;flex-shrink:0}
.pcb-prod-transfer{font-size:.88rem;font-weight:800;color:#059669}
.pcb-prod-transfer-lbl{font-size:.62rem;color:#9ca3af}
.pcb-prod-card{font-size:.75rem;color:#9ca3af;text-decoration:line-through}
.pcb-loading{display:flex;align-items:center;justify-content:center;padding:48px;color:#9ca3af;font-size:.875rem}
.pcb-spinner{width:28px;height:28px;border:3px solid #e5e7eb;border-top-color:#6366f1;border-radius:50%;animation:pcb-spin .7s linear infinite;margin-right:10px;flex-shrink:0}
@keyframes pcb-spin{to{transform:rotate(360deg)}}

/* Toast */
#pcb-toast{position:fixed;bottom:24px;right:24px;background:#1f2937;color:#f9fafb;padding:12px 18px;border-radius:10px;font-size:.85rem;font-weight:500;z-index:2147483647;transform:translateY(70px);opacity:0;transition:all .3s;pointer-events:none;max-width:300px;border-left:4px solid #6366f1}
#pcb-toast.show{transform:translateY(0);opacity:1}
#pcb-toast.ok{border-left-color:#059669}
#pcb-toast.err{border-left-color:#dc2626}
</style>

<div id="pcb-app">
  <div id="pcb-header">
    <h1>⚙️ Armá tu PC</h1>
    <p>Elegí los componentes paso a paso — el builder verifica compatibilidad y agrega todo al carrito de una vez</p>
  </div>
  <div id="pcb-body">
    <div id="pcb-slots"></div>
    <div id="pcb-sidebar">
      <div id="pcb-summary"></div>
    </div>
  </div>
</div>

<!-- Modal — ID único, sin clases que TN intercepte -->
<div id="pcb-overlay">
  <div id="pcb-modal-box">
    <div id="pcb-modal-head">
      <h2 id="pcb-modal-title">Elegir componente</h2>
      <button id="pcb-modal-x">✕</button>
    </div>
    <div id="pcb-modal-search">
      <input id="pcb-search" type="text" placeholder="Buscar...">
    </div>
    <div id="pcb-modal-list"></div>
  </div>
</div>

<!-- Toast -->
<div id="pcb-toast"></div>

<script>
(function () {
'use strict';

/* ===== CONFIG ===== */
var CFG = {
  proxyUrl: 'https://integrados-tn-proxy.vercel.app',
  transferDiscount: 0.25
};

/* ===== SLOTS ===== */
var SLOTS = [
  { key:'cpu',         label:'Procesador',        catId:36289644, req:true  },
  { key:'motherboard', label:'Placa Madre',        catId:36289548, req:true  },
  { key:'ram',         label:'Memoria RAM',        catId:36289518, req:true,  qty:true, qtyOpts:[1,2,4] },
  { key:'gpu',         label:'Placa de Video',     catId:36289624, req:false },
  { key:'storage',     label:'Almacenamiento',     catId:36285772, req:true  },
  { key:'storage2',    label:'Disco 2 (opcional)', catId:36285772, req:false },
  { key:'psu',         label:'Fuente',             catId:36289429, req:true  },
  { key:'case',        label:'Gabinete',           catId:36289440, req:false },
  { key:'cooling',     label:'Refrigeración',      catId:36289654, req:false }
];

var SLOT_MAP = {};
SLOTS.forEach(function(s){ SLOT_MAP[s.key] = s; });

/* ===== ESTADO ===== */
var ST = {
  sel: {},
  cache: {},
  modal: null,
  search: ''
};

/* ===== ICONOS ===== */
var ICO = {
  cpu:'<svg width="22" height="22" viewBox="0 0 24 24" fill="currentColor"><path d="M9 2h6v2h2a2 2 0 012 2v2h2v2h-2v2h2v2h-2v2a2 2 0 01-2 2h-2v2H9v-2H7a2 2 0 01-2-2v-2H3v-2h2v-2H3V9h2V7a2 2 0 012-2h2V2zm-2 5v10h10V7H7zm2 2h6v6H9V9z"/></svg>',
  motherboard:'<svg width="22" height="22" viewBox="0 0 24 24" fill="currentColor"><rect x="2" y="2" width="20" height="20" rx="2" opacity=".2"/><rect x="5" y="5" width="5" height="5" rx="1"/><rect x="14" y="5" width="5" height="5" rx="1"/><rect x="5" y="14" width="5" height="5" rx="1"/><rect x="14" y="15" width="2" height="4" rx="1"/><rect x="18" y="15" width="1" height="4" rx=".5"/></svg>',
  ram:'<svg width="22" height="22" viewBox="0 0 24 24" fill="currentColor"><rect x="2" y="8" width="20" height="8" rx="2"/><rect x="5" y="4" width="2" height="4"/><rect x="9" y="4" width="2" height="4"/><rect x="13" y="4" width="2" height="4"/><rect x="17" y="4" width="2" height="4"/></svg>',
  gpu:'<svg width="22" height="22" viewBox="0 0 24 24" fill="currentColor"><rect x="2" y="7" width="20" height="10" rx="2"/><circle cx="8" cy="12" r="2"/><circle cx="14" cy="12" r="2"/><rect x="5" y="17" width="2" height="2" rx=".5"/><rect x="9" y="17" width="2" height="2" rx=".5"/><rect x="13" y="17" width="2" height="2" rx=".5"/></svg>',
  storage:'<svg width="22" height="22" viewBox="0 0 24 24" fill="currentColor"><rect x="2" y="7" width="20" height="10" rx="2"/><circle cx="17" cy="12" r="1.5"/><rect x="4" y="10" width="9" height="1.5" rx=".75"/><rect x="4" y="13" width="6" height="1.5" rx=".75"/></svg>',
  storage2:'<svg width="22" height="22" viewBox="0 0 24 24" fill="currentColor"><rect x="2" y="7" width="20" height="10" rx="2"/><circle cx="17" cy="12" r="1.5"/><rect x="4" y="10" width="9" height="1.5" rx=".75"/><rect x="4" y="13" width="6" height="1.5" rx=".75"/></svg>',
  psu:'<svg width="22" height="22" viewBox="0 0 24 24" fill="currentColor"><rect x="2" y="5" width="20" height="14" rx="2"/><path d="M8 13l2.5-4 2 3 1.5-2L16 13H8z"/></svg>',
  case:'<svg width="22" height="22" viewBox="0 0 24 24" fill="currentColor"><rect x="3" y="2" width="13" height="20" rx="2"/><rect x="7" y="5" width="5" height="3" rx="1" opacity=".5"/><circle cx="9.5" cy="18.5" r="1"/><rect x="16" y="5" width="5" height="14" rx="1" opacity=".3"/></svg>',
  cooling:'<svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="3" fill="currentColor" stroke="none"/><path d="M12 2v4M12 18v4M4.22 4.22l2.83 2.83M16.95 16.95l2.83 2.83M2 12h4M18 12h4M4.22 19.78l2.83-2.83M16.95 7.05l2.83-2.83"/></svg>',
  trash:'<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M3 6h18M8 6V4h8v2M19 6l-1 14H6L5 6"/></svg>'
};

/* ===== UTILS ===== */
function esc(s){ return String(s).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;'); }
function fmt(n){ return '$'+Math.round(Number(n)||0).toLocaleString('es-AR'); }
function cardPrice(p){ return p/(1-CFG.transferDiscount); }
function hasStock(p){ return p.stock===null||p.stock===undefined||p.stock>0; }
function slotTotal(k){ var s=ST.sel[k]; return s?(s.product.price||0)*(s.qty||1):0; }
function grandTotal(){ return SLOTS.reduce(function(a,sl){return a+slotTotal(sl.key);},0); }

/* ===== COMPATIBILIDAD ===== */
function detectSocket(name){
  var n=(name||'').toUpperCase();
  if(/\bAM5\b/.test(n)) return 'AM5';
  if(/\bAM4\b/.test(n)) return 'AM4';
  if(/LGA\s?1700/.test(n)) return 'LGA1700';
  if(/LGA\s?1200/.test(n)) return 'LGA1200';
  if(/LGA\s?1151/.test(n)) return 'LGA1151';
  if(/TR4|TRX40|TRX50/.test(n)) return 'TRX';
  return null;
}
function detectDDR(name){
  var n=(name||'').toUpperCase();
  if(/DDR5/.test(n)) return 'DDR5';
  if(/DDR4/.test(n)) return 'DDR4';
  if(/DDR3/.test(n)) return 'DDR3';
  return null;
}
function checkCompat(){
  var issues=[];
  var cpu=ST.sel.cpu, mb=ST.sel.motherboard, ram=ST.sel.ram;
  if(cpu&&mb){
    var cs=detectSocket(cpu.product.name), ms=detectSocket(mb.product.name);
    if(cs&&ms&&cs!==ms) issues.push('Socket incompatible: CPU '+cs+' ↔ Madre '+ms);
  }
  if(ram&&mb){
    var rd=detectDDR(ram.product.name), md=detectDDR(mb.product.name);
    if(rd&&md&&rd!==md) issues.push('RAM '+rd+' incompatible con Madre ('+md+')');
  }
  return issues;
}
function getProductCompat(slotKey, pName){
  if(slotKey==='motherboard'){
    var cpu=ST.sel.cpu; if(!cpu) return null;
    var s1=detectSocket(pName), s2=detectSocket(cpu.product.name);
    if(!s1||!s2) return null;
    return s1===s2?'compat':'incompat';
  }
  if(slotKey==='cpu'){
    var mb=ST.sel.motherboard; if(!mb) return null;
    var s1=detectSocket(pName), s2=detectSocket(mb.product.name);
    if(!s1||!s2) return null;
    return s1===s2?'compat':'incompat';
  }
  if(slotKey==='ram'){
    var mb2=ST.sel.motherboard; if(!mb2) return null;
    var rd=detectDDR(pName), md=detectDDR(mb2.product.name);
    if(!rd||!md) return null;
    return rd===md?'compat':'incompat';
  }
  return null;
}

/* ===== API ===== */
function fetchProducts(catId){
  if(ST.cache[catId]) return Promise.resolve(ST.cache[catId]);
  var url=CFG.proxyUrl+'/api/tn?path=products&category_id='+catId+'&per_page=200&page=1';
  return fetch(url)
    .then(function(r){ return r.ok?r.json():Promise.reject(r.status); })
    .then(function(data){
      var arr=Array.isArray(data)?data:[];
      ST.cache[catId]=arr;
      return arr;
    });
}

/* ===== RENDER SLOTS ===== */
function renderSlots(){
  var issues=checkCompat();
  var hasSocketErr=issues.some(function(i){return i.indexOf('Socket')>=0;});
  var hasRamErr=issues.some(function(i){return i.indexOf('RAM')>=0;});

  var html=SLOTS.map(function(sl){
    var s=ST.sel[sl.key];
    var hasProd=!!s;
    var isErr=(hasProd&&sl.key==='cpu'&&hasSocketErr)||(hasProd&&sl.key==='motherboard'&&hasSocketErr)||(hasProd&&sl.key==='ram'&&hasRamErr);
    var cls='pcb-slot'+(hasProd?(isErr?' pcb-err':' pcb-sel'):'');
    var ico=ICO[sl.key]||ICO.cpu;

    var infoHtml=hasProd
      ?'<div class="pcb-slot-name">'+esc(s.product.name)+'</div><div class="pcb-slot-price">'+fmt(s.product.price*(s.qty||1))+' transferencia</div>'
      :'<div class="pcb-slot-name pcb-empty">No seleccionado'+(sl.req?'':' · opcional')+'</div>';

    var qtyHtml='';
    if(sl.qty&&hasProd){
      var cur=s.qty||1;
      qtyHtml='<div class="pcb-qty-group">';
      (sl.qtyOpts||[1,2,4]).forEach(function(q){
        qtyHtml+='<button class="pcb-qty-btn'+(cur===q?' act':'')+'" data-slot="'+sl.key+'" data-qty="'+q+'">'+q+'x</button>';
      });
      qtyHtml+='</div>';
    }

    var rmHtml=hasProd?'<button class="pcb-rm-btn" data-slot="'+sl.key+'" title="Quitar">'+ICO.trash+'</button>':'';
    var btnCls='pcb-choose-btn'+(hasProd?' pcb-change':'');

    return '<div class="'+cls+'">'
      +'<div class="pcb-slot-ico">'+ico+'</div>'
      +'<div class="pcb-slot-info"><div class="pcb-slot-cat">'+esc(sl.label)+'</div>'+infoHtml+'</div>'
      +'<div class="pcb-slot-right">'+qtyHtml
        +'<button class="'+btnCls+'" data-slot="'+sl.key+'">'+(hasProd?'Cambiar':'Elegir ›')+'</button>'
        +rmHtml
      +'</div>'
    +'</div>';
  }).join('');

  document.getElementById('pcb-slots').innerHTML=html;
}

/* ===== RENDER SUMMARY ===== */
function renderSummary(){
  var total=grandTotal();
  var issues=checkCompat();
  var allReq=SLOTS.filter(function(s){return s.req;}).every(function(s){return !!ST.sel[s.key];});
  var anySel=Object.keys(ST.sel).length>0;

  var itemsHtml=SLOTS.map(function(sl){
    var s=ST.sel[sl.key]; if(!s) return '';
    var lbl=sl.label+(s.qty>1?' ×'+s.qty:'');
    return '<div class="pcb-sum-item"><span class="pcb-sum-item-name">'+esc(lbl)+'</span><span class="pcb-sum-item-price">'+fmt(s.product.price*(s.qty||1))+'</span></div>';
  }).join('');
  if(!itemsHtml) itemsHtml='<div class="pcb-sum-empty">Elegí los componentes</div>';

  var totalesHtml='';
  if(total>0) totalesHtml=
    '<div class="pcb-total-row"><span class="pcb-total-lbl">Total transferencia</span><span class="pcb-total-val">'+fmt(total)+'</span></div>'
    +'<div class="pcb-card-note">Tarjeta: '+fmt(cardPrice(total))+'</div>';

  var compatHtml='';
  if(issues.length){
    compatHtml='<div class="pcb-compat-box err">⚠️ Incompatibilidad detectada<ul>'+issues.map(function(i){return'<li>'+esc(i)+'</li>';}).join('')+'</ul></div>';
  } else if(anySel&&Object.keys(ST.sel).length>=2){
    compatHtml='<div class="pcb-compat-box ok">✓ Componentes compatibles</div>';
  }

  var btnOk=allReq&&!issues.length;
  var btnTxt=!allReq?'Faltan componentes obligatorios':issues.length?'Hay incompatibilidades':'Agregar todo al carrito 🛒';

  document.getElementById('pcb-summary').innerHTML=
    '<h3>Tu armado</h3>'
    +itemsHtml+totalesHtml+compatHtml
    +'<button id="pcb-cart-btn"'+(btnOk?'':' disabled')+'>'+btnTxt+'</button>';

  var btn=document.getElementById('pcb-cart-btn');
  if(btn) btn.addEventListener('click',addToCart);
}

/* ===== RENDER MODAL LISTA ===== */
function renderModalList(products,slotKey){
  var q=ST.search.trim().toLowerCase();
  var list=products.filter(function(p){ return !q||(p.name||'').toLowerCase().indexOf(q)>=0; });

  list.sort(function(a,b){
    var as=hasStock(a)?1:0, bs=hasStock(b)?1:0;
    if(bs!==as) return bs-as;
    return (a.price||0)-(b.price||0);
  });

  if(!list.length) return '<div class="pcb-loading">Sin resultados</div>';

  var curSel=ST.sel[slotKey];
  return list.map(function(p){
    var stock=hasStock(p);
    var compat=getProductCompat(slotKey,p.name||'');
    var isCur=curSel&&curSel.product.id===p.id;

    var cls='pcb-prod';
    if(isCur) cls+=' pcb-prod-cur';
    if(!stock) cls+=' pcb-prod-nostock';
    if(compat==='incompat') cls+=' pcb-prod-incompat';

    var imgHtml=(p.images&&p.images.length)
      ?'<img src="'+esc(p.images[0].src)+'" alt="" loading="lazy">'
      :'<div class="pcb-prod-noimg">📦</div>';

    var stockTag=stock?'<span class="pcb-tag pcb-tag-stock">Con stock</span>':'<span class="pcb-tag pcb-tag-nostock">Sin stock</span>';
    var compatTag='';
    if(compat==='compat') compatTag='<span class="pcb-tag pcb-tag-compat">✓ Compatible</span>';
    if(compat==='incompat') compatTag='<span class="pcb-tag pcb-tag-incompat">✗ Incompatible</span>';

    var dataPid=stock?'data-pid="'+p.id+'"':'';

    return '<div class="'+cls+'" '+dataPid+' data-slot="'+slotKey+'">'
      +imgHtml
      +'<div class="pcb-prod-info"><div class="pcb-prod-name">'+esc(p.name||'')+'</div><div class="pcb-prod-tags">'+stockTag+compatTag+'</div></div>'
      +'<div class="pcb-prod-prices"><div class="pcb-prod-transfer">'+fmt(p.price||0)+'</div><div class="pcb-prod-transfer-lbl">transferencia</div><div class="pcb-prod-card">'+fmt(cardPrice(p.price||0))+'</div></div>'
    +'</div>';
  }).join('');
}

/* ===== MODAL ===== */
function openModal(slotKey){
  ST.modal=slotKey;
  ST.search='';
  var sl=SLOT_MAP[slotKey];
  document.getElementById('pcb-modal-title').textContent='Elegir '+sl.label;
  document.getElementById('pcb-search').value='';
  document.getElementById('pcb-modal-list').innerHTML='<div class="pcb-loading"><div class="pcb-spinner"></div>Cargando...</div>';
  document.getElementById('pcb-overlay').setAttribute('data-open','1');
  document.body.style.overflow='hidden';

  fetchProducts(sl.catId)
    .then(function(prods){
      if(ST.modal!==slotKey) return;
      document.getElementById('pcb-modal-list').innerHTML=renderModalList(prods,slotKey);
    })
    .catch(function(){
      if(ST.modal!==slotKey) return;
      document.getElementById('pcb-modal-list').innerHTML='<div class="pcb-loading">Error cargando productos. Reintentá.</div>';
    });
}

function closeModal(){
  ST.modal=null;
  document.getElementById('pcb-overlay').removeAttribute('data-open');
  document.body.style.overflow='';
}

/* ===== SELECCIÓN ===== */
function selectProduct(slotKey,pid){
  var sl=SLOT_MAP[slotKey];
  var prods=ST.cache[sl.catId]||[];
  var p=null;
  for(var i=0;i<prods.length;i++){ if(prods[i].id===pid){p=prods[i];break;} }
  if(!p) return;
  var vid=(p.variants&&p.variants.length)?p.variants[0].id:null;
  var prevQty=(ST.sel[slotKey]&&ST.sel[slotKey].qty)||1;
  ST.sel[slotKey]={ product:p, variantId:vid, qty:sl.qty?prevQty:1 };
  closeModal();
  update();
}

/* ===== CARRITO ===== */
function addToCart(){
  var btn=document.getElementById('pcb-cart-btn');
  if(btn){ btn.disabled=true; btn.textContent='Agregando...'; }

  var items=[];
  SLOTS.forEach(function(sl){
    var s=ST.sel[sl.key];
    if(!s||!s.variantId) return;
    items.push({ pid:s.product.id, vid:s.variantId, qty:s.qty||1 });
  });

  if(!items.length){
    showToast('No hay productos para agregar','err');
    if(btn){ btn.disabled=false; btn.textContent='Agregar todo al carrito 🛒'; }
    return;
  }

  var idx=0, errors=0;
  function next(){
    if(idx>=items.length){
      if(errors===0){
        showToast('¡'+items.length+' producto'+(items.length>1?'s':'')+' agregado'+(items.length>1?'s':'')+' al carrito!','ok');
        setTimeout(function(){ window.location.href='/carrito'; },1100);
      } else {
        showToast('Algunos productos no se pudieron agregar','err');
        setTimeout(function(){ window.location.href='/carrito'; },1500);
      }
      return;
    }
    var item=items[idx++];
    fetch('/carrito',{
      method:'POST',
      headers:{'Content-Type':'application/x-www-form-urlencoded','X-Requested-With':'XMLHttpRequest'},
      body:'add_to_cart[product_id]='+item.pid+'&add_to_cart[variant_id]='+item.vid+'&add_to_cart[quantity]='+item.qty
    }).then(function(r){ if(!r.ok) errors++; next(); }).catch(function(){ errors++; next(); });
  }
  next();
}

/* ===== TOAST ===== */
var _tt;
function showToast(msg,type){
  var el=document.getElementById('pcb-toast');
  el.textContent=msg; el.className='show '+(type||'');
  clearTimeout(_tt); _tt=setTimeout(function(){ el.className=''; },3000);
}

/* ===== UPDATE ===== */
function update(){ renderSlots(); renderSummary(); }

/* ===== EVENTS ===== */
function attachEvents(){
  document.getElementById('pcb-slots').addEventListener('click',function(e){
    var chooseBtn=e.target.closest('.pcb-choose-btn');
    var rmBtn=e.target.closest('.pcb-rm-btn');
    var qtyBtn=e.target.closest('.pcb-qty-btn');
    if(chooseBtn) openModal(chooseBtn.dataset.slot);
    else if(rmBtn){ delete ST.sel[rmBtn.dataset.slot]; update(); }
    else if(qtyBtn){
      var k=qtyBtn.dataset.slot, q=parseInt(qtyBtn.dataset.qty);
      if(ST.sel[k]){ ST.sel[k].qty=q; update(); }
    }
  });

  document.getElementById('pcb-modal-list').addEventListener('click',function(e){
    var card=e.target.closest('.pcb-prod');
    if(!card||!card.dataset.pid) return;
    selectProduct(card.dataset.slot||ST.modal, parseInt(card.dataset.pid));
  });

  document.getElementById('pcb-search').addEventListener('input',function(e){
    ST.search=e.target.value;
    if(!ST.modal) return;
    var sl=SLOT_MAP[ST.modal];
    document.getElementById('pcb-modal-list').innerHTML=renderModalList(ST.cache[sl.catId]||[],ST.modal);
  });

  document.getElementById('pcb-modal-x').addEventListener('click',closeModal);
  document.getElementById('pcb-overlay').addEventListener('click',function(e){ if(e.target===this) closeModal(); });
  document.addEventListener('keydown',function(e){ if(e.key==='Escape'&&ST.modal) closeModal(); });
}

/* ===== INIT ===== */
function init(){
  update();
  attachEvents();
  console.log('[PCBuilder v2] OK');
}

if(document.readyState==='loading') document.addEventListener('DOMContentLoaded',init);
else init();

})();
</script>

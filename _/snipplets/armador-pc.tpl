{# ================================================================
   PC Builder — Armá tu PC | Integrados Argentinos
   Template: templates/page.arma-tu-pc.tpl

   Para crear la página en TN Admin:
     Contenido → Páginas → Nueva página
     Título: "Armá tu PC"
     URL: arma-tu-pc
     Template: page.arma-tu-pc
   ================================================================ #}

{# ── Detectar descuento de transferencia ─────────────────────────
   TN inyecta el descuento de medios de pago en los objetos de
   producto. Buscamos el primer método que sea transferencia/depósito
   y leemos su porcentaje de descuento.
   ──────────────────────────────────────────────────────────────── #}
{% assign transfer_discount = 0.25 %}
{% for method in store.payment_methods %}
  {% assign method_name_lower = method.name | downcase %}
  {% if method_name_lower contains 'transferencia' or method_name_lower contains 'deposito' or method_name_lower contains 'depósito' %}
    {% if method.discount and method.discount > 0 %}
      {% assign transfer_discount = method.discount | divided_by: 100.0 %}
    {% endif %}
  {% endif %}
{% endfor %}

{# ── Inyectar configuración y datos para el builder ──────────────
   window.TN_TRANSFER_DISCOUNT: porcentaje como decimal (ej: 0.25)
   window.TN_BUILDER_DATA: productos por categoría
   Nota: store.products puede estar paginado. Si faltan productos,
   aumentar el límite en el panel o usar la API/Vercel como fallback.
   ──────────────────────────────────────────────────────────────── #}
<script>
/* ── CONFIG del PC Builder (generado por Liquid) ── */
const CONFIG = {
  storeId:  '6990490',
  apiToken: 'a197bf0049d32f7dc2689e69653f0ab2ea8e9d93',
  categories: {
    cpu:         36289644,
    motherboard: 36289548,
    ram:         36289518,
    gpu:         36289624,
    storage:     36285772,
    case:        36289440,
    psu:         36289429,
    cooling:     36289654,
    os:          36289670,
  },
  currency: 'ARS',
  transferDiscount: {{ transfer_discount }},
  vercelUrl: '',
};

/* ── Descuento de transferencia detectado por Liquid ── */
window.TN_TRANSFER_DISCOUNT = {{ transfer_discount }};

/* ── Productos inyectados por Liquid ────────────────────────────
   Iteramos store.products y clasificamos por categoría.
   Si la tienda tiene muchos productos (>200), algunos pueden
   no aparecer aquí; en ese caso el JS los busca vía API.
   ──────────────────────────────────────────────────────────────── */
(function() {
  var data = { cpu: [], motherboard: [], ram: [], gpu: [], storage: [], case: [], psu: [], cooling: [], os: [] };
  var catMap = {
    '36289644': 'cpu',
    '36289548': 'motherboard',
    '36289518': 'ram',
    '36289624': 'gpu',
    '36285772': 'storage',
    '36289440': 'case',
    '36289429': 'psu',
    '36289654': 'cooling',
    '36289670': 'os',
  };

  {% for product in store.products %}
    {% if product.published %}
    (function() {
      var p = {
        id: {{ product.id }},
        name: {{ product.name | json }},
        has_stock: {% if product.available %}true{% else %}false{% endif %},
        images: [{% for img in product.images %}{src: {{ img.src | json }}}{% unless forloop.last %},{% endunless %}{% endfor %}],
        variants: [{% for v in product.variants %}{
          id: {{ v.id }},
          price: '{{ v.price }}',
          compare_at_price: {% if v.compare_at_price %}'{{ v.compare_at_price }}'{% else %}null{% endif %},
          stock: {% if v.stock_management %}{{ v.stock }}{% else %}null{% endif %},
          name: {{ v.name | json }},
          values: [{% for val in v.values %}{{ val.name | json }}{% unless forloop.last %},{% endunless %}{% endfor %}]
        }{% unless forloop.last %},{% endunless %}{% endfor %}]
      };
      {% for cat in product.categories %}
        var key = catMap['{{ cat.id }}'];
        if (key && data[key]) data[key].push(p);
      {% endfor %}
    })();
    {% endif %}
  {% endfor %}

  /* Solo exponer si tenemos datos útiles (al menos una categoría no vacía) */
  var hasData = Object.keys(data).some(function(k) { return data[k].length > 0; });
  if (hasData) window.TN_BUILDER_DATA = data;
})();
</script>

{# ── CSS del Builder ────────────────────────────────────────────── #}
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link rel="stylesheet" href="{{ 'pc-builder.css' | asset_url }}">

{# ── HTML del Builder ───────────────────────────────────────────── #}
<div class="builder-header">
  <div class="builder-header-logo">
    <img src="https://acdn-us.mitiendanube.com/stores/006/990/490/themes/common/logo-6485306494466808717-1779135330-11603d7ab548940f65017a81b9e970221779135330-480-0.webp" alt="Integrados Argentinos">
  </div>
  <h1>Armá tu <span>PC a medida</span></h1>
  <p>Elegí tus componentes, verificamos la compatibilidad y agregamos todo al carrito</p>
  <div class="header-steps">
    <span class="header-step active">1 Procesador</span>
    <span class="header-step active">2 Placa Madre</span>
    <span class="header-step active">3 Memoria RAM</span>
    <span class="header-step">4 Placa de Video</span>
    <span class="header-step">5 Almacenamiento</span>
    <span class="header-step">6 Fuente + Gabinete</span>
  </div>
</div>

<div id="pc-builder-app"></div>

{# ── JS del Builder ─────────────────────────────────────────────── #}
<script src="{{ 'pc-builder.js' | asset_url }}" defer></script>

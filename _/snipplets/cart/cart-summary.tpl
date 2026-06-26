{# Check if store has free shipping without regions or categories #}

{% set has_free_shipping = cart.free_shipping.cart_has_free_shipping or cart.free_shipping.min_price_free_shipping.min_price %}
{% set has_free_shipping_bar = has_free_shipping and cart.free_shipping.min_price_free_shipping.min_price_raw > 0 %}

{# Cart subtotals for cart popup #}

{% if not cart_page %}

  {% if has_free_shipping_bar %}
    {# includes free shipping progress bar: only if store has free shipping with a minimum #}
    <div class="mx-neg-3 mt-2 mb-3">
      {% include "snipplets/shipping/shipping-free-rest.tpl" %}
    </div>
  {% endif %}

  {# Cart shipping and pickup #}

  {% include "snipplets/cart/cart-fulfillment.tpl" %}

{% endif %}

{# Coupon input #}
{% if settings.cart_coupon %}
  <div class="js-visible-on-cart-filled" {% if cart.items_count == 0 %}style="display:none;"{% endif %}>
    {{ component('coupon-input', {
      label_svg_id: 'tag',
      toggle_inactive_svg_id: 'plus',
      toggle_active_svg_id: 'minus',
      spinner_svg_id: 'spinner-third',
      container_classes: {
        container: 'pb-4 bottom-line mb-4',
        content: 'pt-2',
        toggle: 'd-flex align-items-center justify-content-between w-100',
        toggle_icon: 'icon-inline',
        toggle_label: 'd-flex align-items-center font-medium',
        label_icon: 'icon-inline mr-2',
        actions: 'mt-2',
        applied_row: 'd-flex align-items-center justify-content-between',
        applied_code: 'mr-4 font-medium',
        remove_button: 'btn btn-link font-small',
        form: 'form-group mb-0',
        input_wrapper: 'input-append mb-1',
        input: 'form-control',
        apply_button: 'btn btn-inline',
        spinner_icon: 'icon-inline icon-spin svg-icon-text',
        spinner: 'ml-2',
        error: 'alert alert-danger mb-0 mt-2',
      }
    }) }}
  </div>
{% endif %}

{% if cart_page %}
  <div id="cart-sticky-summary" class="position-sticky-md cart-page-totals">

    {% if has_free_shipping_bar %}
      {# includes free shipping progress bar: only if store has free shipping with a minimum #}
      <div class="mb-3 d-none d-md-block">
        {% include "snipplets/shipping/shipping-free-rest.tpl" %}
      </div>
    {% endif %}

{% endif %}

    {# Cart totals #}

    {% include "snipplets/cart/cart-totals.tpl" %}

    {# Cart main CTA #}

    {% set cart_page_value = cart_page ? true : false %}

    {% include "snipplets/cart/cart-button.tpl" with {cart_page: cart_page_value} %}
    
{% if cart_page %}
  {# End of sticky module #}
  </div>
{% endif %}

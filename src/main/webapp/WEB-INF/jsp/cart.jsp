<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jsp/includes/header.jspf" %>
<style>
  /* Botones del bloque final (color celeste) */
  .checkout-actions{ margin-top:16px; display:flex; flex-direction:column; gap:12px; max-width:320px; }
  .btn-primary{
    display:block; width:100%; padding:12px 18px; border-radius:999px;
    background:#3b82f6; color:#fff; border:none; cursor:pointer; font-weight:700;
    box-shadow:0 10px 24px rgba(59,130,246,0.30); transition:background .15s ease, transform .05s ease;
    text-align:center;
  }
  .btn-primary:hover{ background:#2f6fe0; }
  .btn-primary:active{ transform:translateY(1px); }
  .btn-ghost{
    display:block; width:100%; padding:12px 18px; border-radius:999px; text-align:center;
    background:#eef2f7; color:#111; border:1px solid #d8dee4; text-decoration:none;
    transition:background .15s ease, border-color .15s ease;
  }
  .btn-ghost:hover{ background:#e6ebf2; border-color:#cbd3de; }
</style>
<main class="container">
  <h1>Carrito</h1>
  <c:set var="cart" value="${sessionScope.cart}" />
  <c:choose>
    <c:when test="${empty cart}">
      <p>Tu carrito está vacío. <a href="<c:url value='/productos'/>">Ver productos</a></p>
    </c:when>
    <c:otherwise>
      <table class="table" style="width:100%;border-collapse:collapse;margin-top:10px">
        <thead>
          <tr>
            <th style="text-align:left;padding:8px;border-bottom:1px solid #e6eef7;">Producto</th>
            <th style="text-align:right;padding:8px;border-bottom:1px solid #e6eef7;">P.U.</th>
            <th style="text-align:center;padding:8px;border-bottom:1px solid #e6eef7;">Cant.</th>
            <th style="text-align:right;padding:8px;border-bottom:1px solid #e6eef7;">Subtotal</th>
            <th style="padding:8px;border-bottom:1px solid #e6eef7;"></th>
          </tr>
        </thead>
        <tbody>
          <c:set var="total" value="0" />
          <c:forEach var="item" items="${cart.values()}">
            <c:set var="rowSub" value="${item.price * item.qty}" />
            <tr class="row-item">
              <td style="padding:8px;">
                <div style="display:flex;gap:10px;align-items:center;">
                  <c:if test="${not empty item.image}">
                    <img src="<c:url value='/assets/img/products/${item.image}'/>"
                         alt="${item.name}"
                         style="width:60px;height:40px;object-fit:cover;border-radius:6px;border:1px solid #e8eef7;">
                  </c:if>
                  <div>
                    <div style="font-weight:600">${item.name}</div>
                    <div style="font-size:12px;color:#6b7a90">ID: ${item.id}</div>
                  </div>
                </div>
              </td>
              <td style="text-align:right;padding:8px;">
                S/ <span class="unit">${item.price}</span>
              </td>
              <td style="text-align:center;padding:8px;">
                <!-- ACTUALIZAR CANTIDAD -->
                <form method="post" action="<c:url value='/cart'/>"
                      style="display:inline-flex;gap:6px;align-items:center;">
                  <input type="hidden" name="action" value="update"/>
                  <input type="hidden" name="id" value="${item.id}"/>
                  <input class="qty-input" type="number" name="qty" value="${item.qty}" min="1" step="1" style="width:72px;">
                  <button class="btn" type="submit" style="background:#3b82f6;color:#fff;border-radius:8px;padding:8px 14px;font-weight:600;">Actualizar</button>
                </form>
              </td>
              <td style="text-align:right;padding:8px;">
                S/ <span class="row-sub">${rowSub}</span>
              </td>
              <td style="text-align:center;padding:8px;">
                <!-- QUITAR ITEM -->
                <form method="post" action="<c:url value='/cart'/>" style="display:inline;">
                  <input type="hidden" name="action" value="remove"/>
                  <input type="hidden" name="id" value="${item.id}"/>
                  <button type="submit" class="btn" style="background:#ef4444;color:#fff;border-radius:8px;padding:8px 14px;font-weight:600;">Quitar</button>
                </form>
              </td>
            </tr>
            <c:set var="total" value="${total + rowSub}" />
          </c:forEach>
        </tbody>
        <tfoot>
          <tr>
            <th colspan="3" style="text-align:right;padding:10px;border-top:1px solid #e6eef7;">Total</th>
            <th style="text-align:right;padding:10px;border-top:1px solid #e6eef7;">S/ <span id="cartTotal">${total}</span></th>
            <th style="border-top:1px solid #e6eef7;"></th>
          </tr>
        </tfoot>
      </table>
      <!-- MÉTODO DE PAGO + ACCIONES -->
      <h3 style="margin-top:18px;">Método de pago</h3>
      <form id="checkoutForm" method="post" action="<c:url value='/cart'/>" style="margin-top:8px;">
        <input type="hidden" name="action" value="checkout"/>
        <div style="display:flex;flex-wrap:wrap;gap:16px;margin:10px 0;">
          <label style="display:flex;gap:6px;align-items:center;">
            <input type="radio" name="pay" value="card" checked> Tarjeta de crédito
          </label>
          <label style="display:flex;gap:6px;align-items:center;">
            <input type="radio" name="pay" value="debit"> Tarjeta de débito
          </label>
          <label style="display:flex;gap:6px;align-items:center;">
            <input type="radio" name="pay" value="yape"> Yape
          </label>
          <label style="display:flex;gap:6px;align-items:center;">
            <input type="radio" name="pay" value="plin"> Plin
          </label>
          <label style="display:flex;gap:6px;align-items:center;">
            <input type="radio" name="pay" value="cod"> Contraentrega
          </label>
        </div>
        <div class="checkout-actions">
          <!-- Proceder al Pago (celeste) -->
          <button type="submit" class="btn-primary">Proceder al Pago</button>
          <!-- Seguir Comprando -->
          <a class="btn-ghost" href="<c:url value='/productos'/>">Seguir Comprando</a>
        </div>
      </form>
    </c:otherwise>
  </c:choose>
</main>
<script>
  // === Recalcular en vivo Subtotales y Total ===
  function money(n){ return (Math.round(n*100)/100).toFixed(2); }
  function recalcUI(){
    let total = 0;
    document.querySelectorAll('tr.row-item').forEach(tr=>{
      const unit = parseFloat(tr.querySelector('.unit').textContent || '0');
      const qty  = parseInt(tr.querySelector('.qty-input').value || '1', 10);
      const sub  = unit * qty;
      tr.querySelector('.row-sub').textContent = money(sub);
      total += sub;
    });
    const totEl = document.getElementById('cartTotal');
    if (totEl) totEl.textContent = money(total);
  }
  document.querySelectorAll('.qty-input').forEach(i=>{
    i.addEventListener('input', recalcUI);
  });
  recalcUI();

  // === Proceder al Pago (redirige según sesión y método elegido) ===
  (function(){
    const form = document.getElementById('checkoutForm');
    if (!form) return;
    const ctx = '<c:out value="${pageContext.request.contextPath}"/>';
    const isAuth = ${empty sessionScope.authUser ? "false" : "true"};
    form.addEventListener('submit', function(ev){
      ev.preventDefault();
      const pay = form.querySelector('input[name="pay"]:checked')?.value || 'card';
      const pm = (pay === 'card' ? 'tc' :
                 (pay === 'debit' ? 'td' :
                 (pay === 'cod' ? 'ce' : pay)));
      const nextCheckout = '/checkout?pm=' + encodeURIComponent(pm);
      if (isAuth){
        window.location.href = ctx + nextCheckout;
      } else {
        window.location.href = ctx + '/login?next=' + encodeURIComponent(nextCheckout);
      }
    });
  })();
</script>
<%@ include file="/WEB-INF/jsp/includes/footer.jspf" %>

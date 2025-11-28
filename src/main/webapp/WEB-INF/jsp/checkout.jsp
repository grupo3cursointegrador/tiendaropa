<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jsp/includes/header.jspf" %>
<main class="container">
  <h1>Pago</h1>

  <c:set var="cart" value="${sessionScope.cart}" />
  <c:if test="${empty cart}">
    <p>Tu carrito está vacío. <a href="<c:url value='/productos'/>">Ver productos</a></p>
  </c:if>

  <c:if test="${not empty cart}">
    <!-- Resumen del pedido -->
    <section style="margin:14px 0 18px">
      <h3>Resumen</h3>
      <table style="width:100%;border-collapse:collapse;margin-top:8px;">
        <thead>
        <tr>
          <th style="text-align:left;padding:6px;border-bottom:1px solid #e6eef7;">Producto</th>
          <th style="text-align:right;padding:6px;border-bottom:1px solid #e6eef7;">P.U.</th>
          <th style="text-align:center;padding:6px;border-bottom:1px solid #e6eef7;">Cant.</th>
          <th style="text-align:right;padding:6px;border-bottom:1px solid #e6eef7;">Subtotal</th>
        </tr>
        </thead>
        <tbody>
        <c:set var="total" value="0" />
        <c:forEach var="item" items="${cart.values()}">
          <tr>
            <td style="padding:6px;">${item.name}</td>
            <td style="text-align:right;padding:6px;">S/ ${item.price}</td>
            <td style="text-align:center;padding:6px;">${item.qty}</td>
            <td style="text-align:right;padding:6px;">S/ ${item.subtotal}</td>
          </tr>
          <c:set var="total" value="${total + item.subtotal}" />
        </c:forEach>
        </tbody>
        <tfoot>
        <tr>
          <th colspan="3" style="text-align:right;padding:8px;border-top:1px solid #e6eef7;">Total</th>
          <th style="text-align:right;padding:8px;border-top:1px solid #e6eef7;">S/ ${total}</th>
        </tr>
        </tfoot>
      </table>
    </section>

    <!-- Detectar método desde ?pm=... o desde sesión (compat) -->
    <c:set var="pm" value="${param.pm}" />
    <c:choose>
      <c:when test="${pm=='tc'}"><c:set var="pay" value="card"/></c:when>
      <c:when test="${pm=='td'}"><c:set var="pay" value="debit"/></c:when>
      <c:when test="${pm=='yape'}"><c:set var="pay" value="yape"/></c:when>
      <c:when test="${pm=='plin'}"><c:set var="pay" value="plin"/></c:when>
      <c:when test="${pm=='ce'}"><c:set var="pay" value="cod"/></c:when>
      <c:otherwise>
        <c:choose>
          <c:when test="${not empty sessionScope.paymentMethod}">
            <c:set var="pay" value="${sessionScope.paymentMethod}"/>
          </c:when>
          <c:otherwise>
            <c:set var="pay" value="card"/>
          </c:otherwise>
        </c:choose>
      </c:otherwise>
    </c:choose>

    <h3>Método:
      <c:choose>
        <c:when test="${pay=='card'}">Tarjeta de crédito</c:when>
        <c:when test="${pay=='debit'}">Tarjeta de débito</c:when>
        <c:when test="${pay=='yape'}">Yape</c:when>
        <c:when test="${pay=='plin'}">Plin</c:when>
        <c:when test="${pay=='cod'}">Contraentrega</c:when>
      </c:choose>
    </h3>

    <!-- Errores -->
    <c:if test="${not empty error}">
      <div style="margin:10px 0;color:#b00020;">${error}</div>
    </c:if>

    <!-- Formulario / UI según método -->
    <form method="post" action="<c:url value='/checkout'/>" style="margin-top:10px;" enctype="multipart/form-data">
      <input type="hidden" name="pay" value="${pay}"/>
      <c:choose>

  <%-- TARJETA (crédito/débito) --%>
  <c:when test="${pay=='card' || pay=='debit'}">
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;max-width:520px;">
      <label>Nombre en la tarjeta
        <input type="text" name="holder" required style="width:100%;height:38px;padding:6px;border-radius:8px;border:1px solid #d7e0ee;">
      </label>
      <label>Número de tarjeta
        <input type="text" name="number" inputmode="numeric" placeholder="4111 1111 1111 1111" required style="width:100%;height:38px;padding:6px;border-radius:8px;border:1px solid #d7e0ee;">
      </label>
      <label>Vencimiento (MM/AA)
        <input type="text" name="expiry" placeholder="12/28" required style="width:100%;height:38px;padding:6px;border-radius:8px;border:1px solid #d7e0ee;">
      </label>
      <label>CVV
        <input type="password" name="cvv" required style="width:100%;height:38px;padding:6px;border-radius:8px;border:1px solid #d7e0ee;">
      </label>
    </div>
  </c:when>

  <%-- YAPE --%>
  <c:when test="${pay=='yape'}">
    <div class="qr-wrap">
      <div class="qr-card">
        <img src="<c:url value='/assets/img/qr/qr-yape.png'/>" alt="QR Yape" style="max-width:220px;display:block;">
      </div>
      <div>
        <p><strong>Escanea el QR con Yape</strong> y paga el monto total.</p>
        <p><strong>Monto:</strong> S/ ${total}</p>
        <p><strong>Número Yape:</strong> 999 999 999</p>
        <p style="margin:10px 0;"><small>Luego ingresa el <strong>código de operación</strong> o sube el comprobante.</small></p>
        <label>Código de operación
          <input type="text" name="transfer_ref" required style="width:320px;height:38px;padding:6px;border-radius:8px;border:1px solid #d7e0ee;">
        </label>
        <div style="margin-top:8px;">
          <label>Comprobante (opcional)
            <input type="file" name="voucher" accept="image/*,application/pdf">
          </label>
        </div>
      </div>
    </div>
  </c:when>

  <%-- PLIN --%>
  <c:when test="${pay=='plin'}">
    <div class="qr-wrap">
      <div class="qr-card">
        <img src="<c:url value='/assets/img/qr/qr-plin.png'/>" alt="QR Plin" style="max-width:220px;display:block;">
      </div>
      <div>
        <p><strong>Escanea el QR con Plin</strong> y paga el monto total.</p>
        <p><strong>Monto:</strong> S/ ${total}</p>
        <p><strong>Número Plin:</strong> 988 888 888</p>
        <p style="margin:10px 0;"><small>Luego ingresa el <strong>código de operación</strong> o sube el comprobante.</small></p>
        <label>Código de operación
          <input type="text" name="transfer_ref" required style="width:320px;height:38px;padding:6px;border-radius:8px;border:1px solid #d7e0ee;">
        </label>
        <div style="margin-top:8px;">
          <label>Comprobante (opcional)
            <input type="file" name="voucher" accept="image/*,application/pdf">
          </label>
        </div>
      </div>
    </div>
  </c:when>

  <%-- CONTRAENTREGA --%>
  <c:when test="${pay=='cod'}">
    <p><strong>Pago contraentrega.</strong> Cancela al recibir. Confirma tus datos:</p>
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;max-width:620px;">
      <label>Nombre de contacto
        <input type="text" name="contact" required style="width:100%;height:38px;padding:6px;border-radius:8px;border:1px solid #d7e0ee;">
      </label>
      <label>Teléfono
        <input type="text" name="phone" required style="width:100%;height:38px;padding:6px;border-radius:8px;border:1px solid #d7e0ee;">
      </label>
      <label>Dirección
        <input type="text" name="address" required style="width:100%;height:38px;padding:6px;border-radius:8px;border:1px solid #d7e0ee;">
      </label>
      <label>Referencia
        <input type="text" name="reference" style="width:100%;height:38px;padding:6px;border-radius:8px;border:1px solid #d7e0ee;">
      </label>
    </div>
  </c:when>

  <%-- DEFAULT --%>
  <c:otherwise>
    <c:redirect url="/checkout?pm=tc"/>
  </c:otherwise>
</c:choose>
                                
      
      <!-- Acciones -->
      <div style="margin-top:14px;">
        <button type="submit" class="btn">Confirmar pago</button>
        <a class="btn" href="<c:url value='/cart'/>" style="margin-left:10px;background:#6b7a90;color:#fff;">Volver al carrito</a>
      </div>
    </form>
  </c:if>
</main>

<!-- Estilos mínimos locales (no rompen tu CSS global) -->
<style>
  .qr-wrap{display:flex;gap:18px;align-items:flex-start;margin:8px 0 14px}
  .qr-card{border:1px solid #e6eef7;background:#fff;border-radius:10px;padding:10px}
  @media (max-width:768px){.qr-wrap{flex-direction:column}}
</style>

<%@ include file="/WEB-INF/jsp/includes/footer.jspf" %>


<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jsp/includes/header.jspf" %>

<main class="container" style="text-align:center;">
  <h1>¡Pago realizado con éxito!</h1>
  <p>Gracias por tu compra.</p>
  <p>Número de pedido: <strong>${sessionScope.orderNumber}</strong></p>
  <p>Método: 
    <c:choose>
      <c:when test="${sessionScope.paymentMethod=='card'}">Tarjeta de crédito</c:when>
      <c:when test="${sessionScope.paymentMethod=='debit'}">Tarjeta de débito</c:when>
      <c:when test="${sessionScope.paymentMethod=='yape'}">Yape</c:when>
      <c:when test="${sessionScope.paymentMethod=='plin'}">Plin</c:when>
      <c:when test="${sessionScope.paymentMethod=='cod'}">Contraentrega</c:when>
      <c:otherwise>—</c:otherwise>
    </c:choose>
  </p>

  <div style="margin-top:18px;">
    <a class="btn" href="<c:url value='/'/>">Volver al inicio</a>
    <a class="btn" href="<c:url value='/productos'/>" style="margin-left:10px;">Seguir comprando</a>
  </div>
</main>

<%@ include file="/WEB-INF/jsp/includes/footer.jspf" %>

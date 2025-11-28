<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jsp/includes/header.jspf" %>

<!-- Solo estilos para el HERO (no cambia la estructura) -->
<style>
  /* Hero con doble background: gradiente + foto a la derecha */
  .hero{
    position: relative;
    color:#fff;
    padding:60px;
    border-radius:18px;
    margin:16px 0;
    text-align:left;

    /* 1) gradiente   2) imagen real del vestido floral */
    background:
      linear-gradient(135deg, #0A3D62 0%, #154d7e 70%),
      url('<c:url value="/assets/img/products/floral.png"/>');
    background-repeat: no-repeat, no-repeat;
    background-position: left center, right center;
    background-size: auto, 50% 100%;
  }
  /* que el texto no invada la mitad de la foto */
  .hero > *{
    position: relative;
    z-index: 1;
    max-width: 46%;
  }

  /* Responsive: en móvil la foto va debajo del texto */
  @media (max-width: 900px){
    .hero{
      text-align: center;
      background:
        linear-gradient(135deg, #0A3D62 0%, #154d7e 70%),
        url('<c:url value="/assets/img/products/floral.png"/>');
      background-repeat: no-repeat, no-repeat;
      background-position: top center, bottom center;
      background-size: 100% 60%, 100% 240px;
    }
    .hero > *{ max-width:100%; }
  }
</style>

<section class="hero">
  <h1>Moda femenina con estilo</h1>
  <p>Descubre lo nuevo de MUNATEX: calidad, diseño y tendencia.</p>
  <a class="btn" href="${pageContext.request.contextPath}/productos">Ver catálogo</a>
</section>

<section class="grid">
  <div class="card">
    <h3>Catálogo actualizado</h3>
    <p>Gestiona fotos y precios sincronizado al e-commerce.</p>
  </div>
  <div class="card">
    <h3>Pagos seguros</h3>
    <p>Listo para integrar Yape, Plin y tarjetas.</p>
  </div>
  <div class="card">
    <h3>Logística</h3>
    <p>Seguimiento de pedidos y retiro en tienda.</p>
  </div>
</section>

<%@ include file="/WEB-INF/jsp/includes/footer.jspf" %>

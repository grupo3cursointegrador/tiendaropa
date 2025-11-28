<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="active" value="about" scope="request" />
<%@ include file="/WEB-INF/jsp/includes/header.jspf" %>

<style>
  .about-hero{
    background: radial-gradient(1200px 400px at 20% 0%, rgba(116,185,255,.25), transparent 60%),
                linear-gradient(135deg, #0A3D62 0%, #154d7e 70%);
    color:#fff; padding:48px; border-radius:18px; margin:18px 0;
  }
  .about-hero h1{ margin:0 0 10px }
  .about-hero p.lead{ margin:0 0 18px; opacity:.95 }

  .about-cta{ display:flex; gap:12px; flex-wrap:wrap }
  .about-cta .btn{ background:#74B9FF; color:#003; border-radius:12px; padding:10px 16px; font-weight:700 }
  .about-cta .btn-outline{ border:2px solid #fff; color:#fff; background:transparent; border-radius:12px; padding:10px 16px }

  .about-grid{ display:grid; grid-template-columns:1.3fr 1fr; gap:16px; margin-top:18px }
  .about-card{ background:#fff; padding:18px; border-radius:14px; box-shadow:0 6px 24px rgba(10,61,98,.07) }
  .about-card h3{ margin:0 0 8px }

  .kpis{ display:grid; grid-template-columns:repeat(3,1fr); gap:12px; margin-top:12px }
  .kpi{ background:#fff; padding:16px; border-radius:14px; box-shadow:0 6px 24px rgba(10,61,98,.07); text-align:center }
  .kpi .num{ font-size:28px; font-weight:800; color:#0A3D62 }
  .kpi .lbl{ opacity:.8 }

  .team{ display:grid; grid-template-columns:repeat(3,1fr); gap:12px }
  .member{ background:#fff; padding:16px; border-radius:14px; box-shadow:0 6px 24px rgba(10,61,98,.07); display:flex; gap:12px; align-items:center }
  .avatar{ width:56px; height:56px; border-radius:999px; background:#e9eff6; display:grid; place-items:center; font-weight:800; color:#0A3D62; box-shadow: inset 0 0 0 3px #cfe1f7; }
  .role{ font-size:.9rem; opacity:.8 }

  .timeline{ position:relative; padding-left:22px }
  .timeline::before{ content:""; position:absolute; left:10px; top:0; bottom:0; width:2px; background:#dfe6e9 }
  .titem{ position:relative; padding:10px 0 10px 12px }
  .titem::before{ content:""; position:absolute; left:-2px; top:16px; width:10px; height:10px; border-radius:999px; background:#74B9FF; box-shadow:0 0 0 3px #e6f1ff; }

  @media (max-width:900px){
    .about-grid{ grid-template-columns:1fr }
    .kpis{ grid-template-columns:1fr 1fr }
    .team{ grid-template-columns:1fr }
  }
</style>

<main class="container">
  <!-- HERO -->
  <section class="about-hero">
    <h1>Sobre MUNATEX</h1>
    <p class="lead">Somos una marca peruana de moda femenina. Diseños actuales, precios justos y pagos modernos (Yape, Plin y tarjetas).</p>
    <div class="about-cta">
      <a class="btn" href="${pageContext.request.contextPath}/productos">Ver catálogo</a>
      <!-- Solo dejamos Volver a inicio -->
      <a class="btn-outline" href="${pageContext.request.contextPath}/">Volver a inicio</a>
    </div>
  </section>

  <!-- MISIÓN / VISIÓN -->
  <section class="about-grid">
    <div class="about-card">
      <h3>Misión</h3>
      <p>Hacer que vestirte sea fácil y emocionante, con prendas cómodas y bien hechas, desde el catálogo hasta la entrega.</p>
    </div>
    <div class="about-card">
      <h3>Visión</h3>
      <p>Ser la tienda online favorita en Perú por su experiencia simple, envíos rápidos y servicio cercano.</p>
    </div>
  </section>

  <!-- KPIs -->
  <section class="kpis">
    <div class="kpi"><div class="num">+120</div><div class="lbl">Productos activos</div></div>
    <div class="kpi"><div class="num">24–48 h</div><div class="lbl">Despachos Lima</div></div>
    <div class="kpi"><div class="num">7 días</div><div class="lbl">Cambios sin complicaciones</div></div>
  </section>

  <!-- EQUIPO -->
  <section class="about-card" style="margin-top:16px;">
    <h3>Nuestro equipo</h3>
    <div class="team">
      <div class="member"><div class="avatar">AQ</div><div><strong>Antonio Q.</strong><div class="role">Dirección & Operaciones</div></div></div>
      <div class="member"><div class="avatar">DL</div><div><strong>D. López</strong><div class="role">Atención al Cliente</div></div></div>
      <div class="member"><div class="avatar">MC</div><div><strong>M. Chávez</strong><div class="role">Logística</div></div></div>
    </div>
  </section>

  <!-- HISTORIA -->
  <section class="about-card" style="margin-top:16px;">
    <h3>Nuestra historia</h3>
    <div class="timeline">
      <div class="titem"><strong>2023</strong> — Primer catálogo digital.</div>
      <div class="titem"><strong>2024</strong> — Integración de pagos y envíos nacionales.</div>
      <div class="titem"><strong>2025</strong> — Lanzamiento de la web con carrito y seguimiento.</div>
    </div>
  </section>

  <!-- CONTACTO (la sección se mantiene, solo quitamos el botón que hacía scroll) -->
  <section id="contacto" class="about-card" style="margin-top:16px;">
    <h3>Contacto</h3>
    <p>¿Dudas o pedidos especiales? Escríbenos:</p>
    <ul style="margin:0; padding-left:18px;">
      <li>Desde el flujo de <em>Carrito → Confirmar pedido</em>.</li>
      <li>O por nuestras redes en el pie de página.</li>
    </ul>
  </section>
</main>

<%@ include file="/WEB-INF/jsp/includes/footer.jspf" %>


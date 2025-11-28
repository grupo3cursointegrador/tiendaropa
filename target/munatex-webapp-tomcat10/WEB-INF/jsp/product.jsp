<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ include file="/WEB-INF/jsp/includes/header.jspf" %>

<style>
  :root{
    --brand:#3b82f6; --brand-hover:#2f6fe0; --btn-text:#fff;
    --btn-w:130px; /* mismo ancho de botones */
  }
  .product-detail{
    display:grid; grid-template-columns: 1fr 1fr; gap:36px; align-items:start; margin-top:10px;
  }
  .pd-image{
    width:100%; max-width:680px; height:460px; object-fit:cover; border-radius:16px;
    box-shadow: 0 12px 30px rgba(0,0,0,.12);
    transition: transform .2s ease, box-shadow .2s ease; will-change: transform;
  }
  .pd-image:hover{ transform: translateY(-4px) scale(1.01); box-shadow: 0 20px 40px rgba(0,0,0,.20); }

  .pd-title{ margin:0 0 12px; }
  .pd-price{ color:#4a5568; font-size:28px; font-weight:700; margin:0 0 16px; }

  /* Stepper */
  .qty-wrap{ display:inline-flex; align-items:center; border:1px solid #d8dee4; border-radius:999px; overflow:hidden; }
  .qty-btn{ width:38px; height:38px; border:none; background:#f4f6fa; cursor:pointer; font-size:18px; }
  .qty-input{ width:56px; height:38px; border:none; text-align:center; outline:none; }

  /* === Botones con el MISMO tamaño visual === */
  .btn-primary,
  .btn-ghost{
    width: var(--btn-w);
    padding: 12px 0;
    text-align: center;
    border-radius: 999px;
    box-sizing: border-box;
  }
  .btn-primary{
    background: var(--brand); color: var(--btn-text);
    border:1px solid transparent;
    cursor:pointer; font-weight:700;
    box-shadow:0 10px 24px rgba(59,130,246,0.30); transition:background .15s ease, transform .05s ease;
  }
  .btn-primary:hover{ background:var(--brand-hover); }
  .btn-primary:active{ transform:translateY(1px); }

  .btn-ghost{
    display:inline-block; text-decoration:none;
    background:#eef2f7; color:#111; border:1px solid #d8dee4;
    transition:background .15s ease, border-color .15s ease;
  }
  .btn-ghost:hover{ background:#e6ebf2; border-color:#cbd3de; }

  .pd-actions{ display:flex; gap:14px; align-items:center; margin-top:16px; }
  .pd-actions .btn-ghost{ white-space:nowrap; }

  /* Secciones informativas */
  .pd-desc{ margin:16px 0 18px; line-height:1.6; color:#2d3748; }
  .section-title{ margin:18px 0 8px; font-weight:700; }
  .pd-list{ margin:0; padding-left:20px; }
  .pd-list li{ margin:6px 0; color:#2d3748; }

  /* Toast (si no existe, se crea por JS) */
  #toast-box{ position:fixed; right:18px; bottom:18px; z-index:9999; }
  .toast{ opacity:0; transform: translateY(8px); background:#111; color:#fff; padding:10px 14px; border-radius:10px; margin-top:8px; box-shadow: 0 10px 24px rgba(0,0,0,.25); transition: opacity .2s ease, transform .2s ease; }

  @media (max-width: 980px){
    .product-detail{ grid-template-columns:1fr; }
    .pd-image{ height:340px; }
  }
</style>

<main class="container">
  <%-- Mapear imagen por id (si aún no usas product.image) --%>
  <c:set var="imgFile" value="" />
  <c:choose>
    <c:when test="${product.id == 1}"><c:set var="imgFile" value="bomber.png"/></c:when>
    <c:when test="${product.id == 2}"><c:set var="imgFile" value="denim.png"/></c:when>
    <c:when test="${product.id == 3}"><c:set var="imgFile" value="floral.png"/></c:when>
    <c:when test="${product.id == 4}"><c:set var="imgFile" value="palazzo.png"/></c:when>
    <c:otherwise><c:set var="imgFile" value="bomber.png"/></c:otherwise>
  </c:choose>

  <%-- Descripciones por producto --%>
  <c:set var="desc" value="" />
  <c:set var="bul1" value="Material de alta calidad" />
  <c:set var="bul2" value="Disponible en varias tallas" />
  <c:set var="bul3" value="Fácil de lavar y mantener" />
  <c:set var="bul4" value="Diseño moderno y versátil" />
  <c:choose>
    <c:when test="${product.id == 1}">
      <c:set var="desc" value="Casaca bomber con acabado premium y ajuste moderno. Ideal para usar sobre polos o blusas, combinando estilo urbano con comodidad para el día a día."/>
    </c:when>
    <c:when test="${product.id == 2}">
      <c:set var="desc" value="Jeans denim clásico con calce favorecedor. Tela resistente con la elasticidad justa para acompañarte en tus actividades sin perder la forma."/>
    </c:when>
    <c:when test="${product.id == 3}">
      <c:set var="desc" value="Hermoso vestido con estampado floral que resalta tu elegancia. Perfecto para eventos especiales o salidas casuales. Confeccionado en tela suave y cómoda."/>
    </c:when>
    <c:when test="${product.id == 4}">
      <c:set var="desc" value="Pantalón palazzo de caída fluida que estiliza y brinda libertad de movimiento. Ideal para looks formales o casuales con un toque sofisticado."/>
    </c:when>
    <c:otherwise>
      <c:set var="desc" value="Prenda cómoda y versátil para combinar con diferentes estilos. Fabricada con materiales seleccionados para una mejor durabilidad."/>
    </c:otherwise>
  </c:choose>

  <div class="product-detail">
    <div>
      <img class="pd-image" src="<c:url value='/assets/img/products/${imgFile}'/>" alt="${product.name}">
    </div>
    <div>
      <h1 class="pd-title">${product.name}</h1>
      <div class="pd-price">S/ ${product.price}</div>
      <p class="pd-desc">${desc}</p>

      <form method="post" action="<c:url value='/carrito'/>">
        <input type="hidden" name="action" value="add"/>
        <input type="hidden" name="id" value="${product.id}"/>
        <input type="hidden" name="name" value="${product.name}"/>
        <input type="hidden" name="price" value="${product.price}"/>
        <input type="hidden" name="image" value="${imgFile}"/>

        <label style="display:block; margin:12px 0 10px;">Cantidad</label>
        <div class="qty-wrap">
          <button type="button" class="qty-btn" id="minus">−</button>
          <input class="qty-input" id="qty" name="qty" type="number" value="1" min="1">
          <button type="button" class="qty-btn" id="plus">+</button>
        </div>

        <div class="pd-actions">
          <a class="btn-ghost" href="<c:url value='/productos'/>">Volver al Catálogo</a>
          <button type="submit" class="btn-primary">Agregar al Carrito</button>
        </div>
      </form>

      <h3 class="section-title">Detalles del Producto</h3>
      <ul class="pd-list">
        <li>${bul1}</li>
        <li>${bul2}</li>
        <li>${bul3}</li>
        <li>${bul4}</li>
      </ul>

      <h3 class="section-title">Política de Devolución</h3>
      <p class="pd-desc" style="margin-top:6px;">
        Aceptamos devoluciones dentro de los <strong>30 días</strong> posteriores a la compra. El producto debe estar en
        perfecto estado, con etiquetas y empaque original. Para más información, contáctanos por nuestros canales.
      </p>
    </div>
  </div>
</main>

<script>
  /* Stepper cantidad */
  (function(){
    const minus=document.getElementById('minus'), plus=document.getElementById('plus'), qty=document.getElementById('qty');
    if(!minus||!plus||!qty) return;
    minus.addEventListener('click',()=> qty.value=Math.max(1,(parseInt(qty.value||'1',10)-1)));
    plus.addEventListener('click', ()=> qty.value=1+(parseInt(qty.value||'1',10)));
  })();

  /* Helpers: badge + toast (solo si no existen) */
  (function(){
    if (!window.findCartBadge) {
      window.findCartBadge = function(){
        return document.querySelector('[data-cart-count], #cart-count, #cartCount, .cart-count, .nav-cart-count');
      };
    }
    if (!window.bumpCartCount) {
      window.bumpCartCount = function(delta){
        const b = findCartBadge(); if(!b) return;
        let n = parseInt((b.textContent||'').trim(),10); if(isNaN(n)) n = 0;
        n += (isNaN(delta)?0:delta);
        b.textContent = String(n);
        if (n > 0) b.classList.remove('hide'); else b.classList.add('hide');
        b.classList.remove('pulse'); void b.offsetWidth; b.classList.add('pulse');
      };
    }
    if (!window.toast) {
      window.toast = function(msg){
        let box = document.getElementById('toast-box');
        if(!box){
          box=document.createElement('div'); box.id='toast-box';
          box.style.position='fixed'; box.style.right='18px'; box.style.bottom='18px'; box.style.zIndex='9999';
          document.body.appendChild(box);
        }
        const t = document.createElement('div');
        t.textContent = msg;
        t.style.cssText = 'opacity:0;transform:translateY(8px);background:#111;color:#fff;padding:10px 14px;border-radius:10px;margin-top:8px;box-shadow:0 10px 24px rgba(0,0,0,.25);transition:opacity .2s, transform .2s';
        box.appendChild(t);
        requestAnimationFrame(()=>{ t.style.opacity='1'; t.style.transform='translateY(0)'; });
        setTimeout(()=>{ t.style.opacity='0'; t.style.transform='translateY(8px)'; t.addEventListener('transitionend',()=>t.remove(),{once:true}); }, 2200);
      };
    }
  })();

  /* Interceptor AJAX para formularios que postean a /carrito */
  (function(){
    function isCartForm(form){
      try {
        const u = new URL(form.getAttribute('action') || form.action, location.href);
        return /\/carrito$/.test(u.pathname);
      } catch(e){
        const a = form.getAttribute('action') || form.action || '';
        return a.endsWith('/carrito');
      }
    }
    function handleSubmit(ev){
      const f = ev.target;
      if (!(f && f.tagName === 'FORM')) return;
      if (!isCartForm(f)) return;
      ev.preventDefault();

      const fd = new FormData(f);
      let qty = parseInt(fd.get('qty')||'1',10); if(isNaN(qty)||qty<1) qty=1;

      const body = new URLSearchParams();
      fd.forEach((v,k)=> body.append(k, v));
      body.append('ajax','1');

      const action = f.getAttribute('action') || f.action;
      const url = (action.includes('?') ? action+'&' : action+'?') + 'ajax=1';

      fetch(url, {
        method: 'POST',
        headers: {
          'Content-Type':'application/x-www-form-urlencoded; charset=UTF-8',
          'X-Requested-With': 'XMLHttpRequest'
        },
        body: body.toString(),
        credentials: 'same-origin',
        redirect: 'follow'
      }).then((res)=>{
        if (res.status === 204 || (res.status >= 200 && res.status < 400)) {
          bumpCartCount(qty);
          toast('Producto agregado al carrito');
        } else {
          toast('No se pudo agregar (HTTP ' + res.status + ')');
        }
      }).catch(()=> toast('No se pudo agregar (network)'));
    }
    window.addEventListener('submit', handleSubmit, true);
  })();
</script>

<%@ include file="/WEB-INF/jsp/includes/footer.jspf" %>

<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ include file="/WEB-INF/jsp/includes/header.jspf" %>

<style>
  :root {
    --product-thumb: 220px;
    --card-w: 260px;
    --gap: 24px;
    /* Celeste del sitio */
    --brand: #3b82f6;
    --brand-hover: #2f6fe0;
    --btn-text: #fff;
    /* ANCHO IGUAL para ambos botones */
    --btn-w: 130px;
  }
  .products-toolbar{ display:flex; align-items:center; justify-content:space-between; gap:16px; margin:12px 0 24px; flex-wrap:wrap; }
  .products-toolbar .search{ flex:1 1 420px; display:flex; gap:10px; align-items:center; }
  .products-toolbar .search input[type="text"]{ width:100%; padding:10px 14px; border:1px solid #d8dee4; border-radius:999px; outline:none; }
  .products-toolbar .sort{ display:flex; align-items:center; gap:10px; }
  .products-toolbar select{ padding:10px 12px; border:1px solid #d8dee4; border-radius:10px; background:#fff; }

  .products{ display:grid; grid-template-columns:repeat(4, var(--card-w)); gap:var(--gap); justify-content:center; }
  .product-card{ width:var(--card-w); }

  .products .product-card img{
    width:var(--product-thumb); height:var(--product-thumb); object-fit:cover; aspect-ratio:1/1;
    display:block; margin:0 auto 8px; border-radius:8px;
    transition: transform .18s ease, box-shadow .18s ease, filter .18s ease; will-change: transform;
  }
  .product-card:hover img, .product-card:focus-within img{
    transform: translateY(-6px) scale(1.02); box-shadow: 0 14px 28px rgba(0,0,0,.18); filter: saturate(1.03);
  }

  .actions{ display:flex; gap:12px; align-items:center; margin-top:12px; }

  /* === Botones con el MISMO tamaño visual === */
  .btn-primary,
  .btn-ghost{
    width: var(--btn-w);
    padding: 10px 0;
    text-align: center;
    border-radius: 999px;
    box-sizing: border-box; /* el borde cuenta en el ancho */
  }

  /* Primary celeste con borde transparente para igualar el ghost */
  .btn-primary{
    background: var(--brand);
    color: var(--btn-text);
    border: 1px solid transparent;
    cursor: pointer;
    font-weight: 600;
    box-shadow: 0 6px 16px rgba(59,130,246,0.28);
    transition: background .15s ease, transform .05s ease;
  }
  .btn-primary:hover{ background: var(--brand-hover); }
  .btn-primary:active{ transform: translateY(1px); }

  /* Ghost (mismo ancho) */
  .btn-ghost{
    background:#eef2f7; color:#111; border:1px solid #d8dee4; text-decoration:none;
    transition:background .15s ease, border-color .15s ease;
  }
  .btn-ghost:hover{ background:#e6ebf2; border-color:#cbd3de; }

  /* Toast (si no existe, el script lo crea con estilos inline) */
  #toast-box{ position:fixed; right:18px; bottom:18px; z-index:9999; }
  .toast{ opacity:0; transform: translateY(8px); background:#111; color:#fff; padding:10px 14px; border-radius:10px; margin-top:8px; box-shadow: 0 10px 24px rgba(0,0,0,.25); transition: opacity .2s ease, transform .2s ease; }
  .toast.show{ opacity:1; transform: translateY(0); }
</style>

<main class="container">
  <h2>Productos</h2>

  <!-- Buscar y ordenar (autosubmit) -->
  <form class="products-toolbar" method="get" action="<c:url value='/productos'/>">
    <div class="search">
      <input type="text" name="q" placeholder="Buscar productos..." value="${fn:escapeXml(q)}"/>
    </div>
    <div class="sort">
      <label for="sort">Ordenar por:</label>
      <select id="sort" name="sort">
        <option value="featured"  ${sort == 'featured'  ? 'selected' : ''}>Destacados</option>
        <option value="price_asc" ${sort == 'price_asc' ? 'selected' : ''}>Precio: Menor a Mayor</option>
        <option value="price_desc"${sort == 'price_desc'? 'selected' : ''}>Precio: Mayor a Menor</option>
        <option value="name_az"   ${sort == 'name_az'   ? 'selected' : ''}>Nombre A-Z</option>
      </select>
    </div>
  </form>

  <div class="products">
    <c:forEach var="p" items="${products}">
      <div class="product-card">
        <c:set var="imgFile" value="" />
        <c:choose>
          <c:when test="${p.id == 1}"><c:set var="imgFile" value="bomber.png"/></c:when>
          <c:when test="${p.id == 2}"><c:set var="imgFile" value="denim.png"/></c:when>
          <c:when test="${p.id == 3}"><c:set var="imgFile" value="floral.png"/></c:when>
          <c:when test="${p.id == 4}"><c:set var="imgFile" value="palazzo.png"/></c:when>
          <c:otherwise><c:set var="imgFile" value="bomber.png"/></c:otherwise>
        </c:choose>

        <img src="<c:url value='/assets/img/products/${imgFile}'/>" alt="${p.name}">
        <h3>${p.name}</h3>
        <p>S/ ${p.price}</p>

        <form method="post" action="<c:url value='/carrito'/>" class="inline-form">
          <input type="hidden" name="action" value="add"/>
          <input type="hidden" name="id" value="${p.id}"/>
          <input type="hidden" name="name" value="${p.name}"/>
          <input type="hidden" name="price" value="${p.price}"/>
          <input type="hidden" name="image" value="${imgFile}"/>
          <label style="display:flex;gap:8px;align-items:center;">
            Cant:
            <input type="number" name="qty" value="1" min="1" style="width:70px;">
          </label>
          <div class="actions">
            <button type="submit" class="btn-primary">Agregar</button>
            <c:url var="detailUrl" value="/productos"><c:param name="id" value="${p.id}"/></c:url>
            <a class="btn-ghost" href="${detailUrl}">Detalles</a>
          </div>
        </form>
      </div>
    </c:forEach>
  </div>
</main>

<script>
  /* autosubmit buscar/ordenar */
  (function(){
    const form = document.querySelector('.products-toolbar'); if (!form) return;
    const q = form.querySelector('input[name="q"]'); const s = form.querySelector('select[name="sort"]');
    s.addEventListener('change', ()=> form.submit());
    let t; q.addEventListener('input', ()=>{ clearTimeout(t); t=setTimeout(()=>form.submit(),450); });
  })();

  /* ==== helpers: badge + toast ==== */
  (function(){
    if (!window.findCartBadge) {
      window.findCartBadge = function(){
        return document.querySelector('[data-cart-count], #cart-count, #cartCount, .cart-count, .nav-cart-count');
      };
    }
    window.bumpCartCount = function(delta){
      const b = findCartBadge(); if(!b) return;
      let n = parseInt((b.textContent||'').trim(),10); if(isNaN(n)) n = 0;
      n += (isNaN(delta)?0:delta);
      b.textContent = String(n);
      if (n > 0) b.classList.remove('hide'); else b.classList.add('hide');
      b.classList.remove('pulse'); void b.offsetWidth; b.classList.add('pulse');
    };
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

  /* ==== Interceptor global de SUBMIT hacia /carrito (captura) ==== */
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
      }).catch(()=>{ toast('No se pudo agregar (network)'); });
    }
    window.addEventListener('submit', handleSubmit, true);
    document.addEventListener('click', function(e){
      const a = e.target.closest('a');
      if (!a) return;
      const f = a.closest('form');
      if (f && isCartForm(f)) e.stopPropagation();
    }, true);
  })();
</script>

<%@ include file="/WEB-INF/jsp/includes/footer.jspf" %>


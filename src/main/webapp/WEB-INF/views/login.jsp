<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1"/>
  <title>Iniciar Sesión – MUNATEX</title>
  <style>
    :root{ --blue:#0A3D62; --blue-light:#74B9FF; --bg:#F5F8FA; --card:#FFFFFF; --muted:#DFE6E9; --text:#1A2B3C; }
    html,body{height:100%} *{box-sizing:border-box}
    body{margin:0;background:var(--bg);color:var(--text);
         font-family:system-ui,-apple-system,Segoe UI,Roboto,'Helvetica Neue',Arial,sans-serif;
         display:grid;place-items:center;padding:24px}
    .auth-wrap{width:min(520px,92vw);background:var(--card);border-radius:18px;
               box-shadow:0 15px 45px rgba(10,61,98,.12);padding:26px 26px 22px}
    .brand-badge{width:58px;height:58px;border-radius:14px;margin:-10px auto 6px auto;display:grid;place-items:center;
                 background:radial-gradient(40px 40px at 50% 50%,rgba(116,185,255,.35),transparent 70%),var(--blue);
                 box-shadow:0 8px 22px rgba(10,61,98,.35)}
    .brand-badge img{width:40px;height:40px}
    h1.title{font-size:20px;text-align:center;margin:6px 0 4px}
    p.subtitle{text-align:center;opacity:.85;margin:0 0 14px}
    .tabs{background:#f0f3f9;border-radius:999px;padding:4px;display:flex;gap:6px;margin:8px auto 18px;width:fit-content}
    .tab-btn{appearance:none;border:0;border-radius:999px;padding:8px 16px;background:transparent;cursor:pointer;font-weight:700;color:#3a4a5e}
    .tab-btn.active{background:#fff;box-shadow:0 2px 6px rgba(10,61,98,.14)}
    .pane{display:none}.pane.active{display:block}
    .form label{display:block;font-weight:600;margin:12px 0 6px}
    .form input[type="email"],.form input[type="password"],.form input[type="text"]{width:100%;padding:12px 14px;border:1px solid var(--muted);border-radius:12px;background:#fff}
    .actions{margin-top:18px;display:flex;flex-direction:column;gap:10px}
    .btn{display:inline-block;text-align:center;border:0;border-radius:12px;padding:12px 16px;cursor:pointer;font-weight:800;background:var(--blue-light);color:#003;box-shadow:0 10px 22px rgba(116,185,255,.35)}
    .btn:hover{filter:brightness(.98)}
    .btn-outline{background:#fff;color:var(--blue);border:2px solid var(--blue);font-weight:700}
    .aux{display:flex;justify-content:space-between;align-items:center;margin-top:8px;gap:10px;font-size:.95rem}
    .aux a{color:var(--blue);text-decoration:none}.aux a:hover{text-decoration:underline}
    #toast-box{position:fixed;right:18px;bottom:18px;z-index:9999}
    .toast{opacity:0;transform:translateY(8px);background:#111;color:#fff;padding:10px 14px;border-radius:10px;margin-top:8px;box-shadow:0 10px 24px rgba(0,0,0,.25);transition:opacity .2s,transform .2s}
    .toast.show{opacity:1;transform:translateY(0)}
  </style>
</head>
<body>
  <main class="auth-wrap" data-ctx="${ctx}">
    <div class="brand-badge">
      <img src="<c:url value='/assets/img/brand/logo.png'/>" alt="MUNATEX">
    </div>
    <h1 class="title">Bienvenido a MUNATEX</h1>
    <p class="subtitle">Inicia sesión o crea tu cuenta</p>

    <div class="tabs" role="tablist" aria-label="Acceso">
      <button class="tab-btn active" id="tab-login"  role="tab" aria-controls="pane-login"  aria-selected="true">Iniciar Sesión</button>
      <button class="tab-btn"        id="tab-signup" role="tab" aria-controls="pane-signup" aria-selected="false">Registrarse</button>
    </div>

    <!-- LOGIN (ahora POST real a /login + hidden 'next') -->
    <section id="pane-login" class="pane active" role="tabpanel" aria-labelledby="tab-login">
      <form id="loginForm" class="form" method="post" action="<c:url value='/login'/>">
        <input type="hidden" name="next" id="nextField" value=""/>

        <label>Correo electrónico</label>
        <input type="email" name="email" placeholder="tu@email.com" required>

        <label>Contraseña</label>
        <input type="password" name="password" placeholder="••••••••" required>

        <div class="aux">
          <a href="#" id="link-forgot">¿Olvidaste tu contraseña?</a>
          <a href="${ctx}/" class="back-link">Volver a inicio</a>
        </div>

        <div class="actions">
          <button type="submit" class="btn">Iniciar Sesión</button>
        </div>
      </form>

      <div class="tip" style="text-align:center;font-size:.9rem;opacity:.8;margin-top:8px">
        Tip: usa <strong>admin@munatex.com</strong> para ver el panel de administración
      </div>
    </section>

    <!-- SIGNUP (simulado) -->
    <section id="pane-signup" class="pane" role="tabpanel" aria-labelledby="tab-signup">
      <form class="form sim-signup" action="javascript:void(0)">
        <label>Nombre completo</label>
        <input type="text" name="fullname" placeholder="María García" required>

        <label>Correo electrónico</label>
        <input type="email" name="email" placeholder="tu@email.com" required>

        <label>Contraseña</label>
        <input type="password" name="password" placeholder="••••••••" required>

        <label>Confirmar contraseña</label>
        <input type="password" name="confirm" placeholder="••••••••" required>

        <div class="actions">
          <button type="submit" class="btn">Crear Cuenta</button>
          <a class="btn btn-outline" href="${ctx}/">Volver a inicio</a>
        </div>
      </form>
    </section>

    <!-- RESET (simulado) -->
    <section id="pane-reset" class="pane" aria-hidden="true">
      <h2 style="margin:0 0 12px;font-size:20px;">Recuperar Contraseña</h2>
      <p style="margin:0 0 12px;opacity:.9">Ingresa tu correo y te enviaremos instrucciones.</p>
      <form class="form sim-reset" action="javascript:void(0)">
        <label>Correo electrónico</label>
        <input type="email" name="email" placeholder="tu@email.com" required>
        <div class="actions">
          <button type="submit" class="btn">Enviar Instrucciones</button>
          <a class="btn btn-outline" href="${ctx}/">Volver a inicio</a>
        </div>
      </form>
      <div style="margin-top:10px">
        <a href="#" id="go-back" style="color:var(--blue);font-weight:700;text-decoration:none">← Volver</a>
      </div>
    </section>
  </main>

  <div id="toast-box"></div>

  <script>
    // Toast util
    function toast(msg){
      const box = document.getElementById('toast-box');
      const t = document.createElement('div'); t.className='toast'; t.textContent=msg;
      box.appendChild(t); requestAnimationFrame(()=>t.classList.add('show'));
      setTimeout(()=>{ t.classList.remove('show'); t.addEventListener('transitionend',()=>t.remove(),{once:true}) }, 2200);
    }

    // Tabs
    const tabLogin  = document.getElementById('tab-login');
    const tabSignup = document.getElementById('tab-signup');
    const paneLogin = document.getElementById('pane-login');
    const paneSignup= document.getElementById('pane-signup');
    const paneReset = document.getElementById('pane-reset');
    function showPane(p){ [paneLogin,paneSignup,paneReset].forEach(x=>x.classList.remove('active')); p.classList.add('active');
      tabLogin.classList.toggle('active',p===paneLogin); tabSignup.classList.toggle('active',p===paneSignup); }
    tabLogin.addEventListener('click',e=>{e.preventDefault();showPane(paneLogin)});
    tabSignup.addEventListener('click',e=>{e.preventDefault();showPane(paneSignup)});
    document.getElementById('link-forgot').addEventListener('click',e=>{e.preventDefault();showPane(paneReset)});
    document.getElementById('go-back').addEventListener('click',e=>{e.preventDefault();showPane(paneLogin)});

    // ---- Popular el hidden 'next' para que el backend redirija al pago ----
    (function(){
      const ctx = document.querySelector('.auth-wrap').dataset.ctx || '';
      const url = new URL(window.location.href);
      let next = url.searchParams.get('next')
             || url.searchParams.get('return')
             || url.searchParams.get('redirect')
             || url.searchParams.get('continue')
             || '';

      // Si no vino next, usa referrer si apunta a /checkout o /carrito
      if (!next && document.referrer){
        try{
          const r = new URL(document.referrer);
          if (/\/(checkout|carrito)/i.test(r.pathname)){
            next = r.pathname + (r.search || '');
          }
        }catch(_){}
      }

      // Normalizar: quitar el contextPath si viene incluido, y asegurar que empiece con "/"
      if (next && ctx && next.startsWith(ctx)) next = next.substring(ctx.length);
      if (next && !next.startsWith('/')) next = '/' + next;

      // Por defecto, vuelve a inicio
      if (!next) next = '/';

      const nf = document.getElementById('nextField');
      if (nf) nf.value = next;
    })();

    // --- Simulaciones (solo para signup/reset) ---
    document.querySelector('.sim-signup').addEventListener('submit', e=>{
      e.preventDefault(); toast('Cuenta creada (simulado)');
      setTimeout(()=>{ window.location.href = '<c:url value="/"/>'; }, 800);
    });
    document.querySelector('.sim-reset').addEventListener('submit', e=>{
      e.preventDefault(); toast('Instrucciones enviadas (simulado)');
      setTimeout(()=>{ showPane(paneLogin); }, 800);
    });
  </script>
</body>
</html>

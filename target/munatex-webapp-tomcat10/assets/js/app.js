/* app.js – MUNATEX (forzado sin tocar estructura)
   1) Hero con imagen real del "Vestido Floral" ocupando la mitad derecha
   2) Iconos en links de Facebook/Instagram/TikTok
   3) Add to cart por AJAX (x-www-form-urlencoded + ajax=1), toast y badge
*/
(() => {
  "use strict";

  // ---------------------------
  // Helpers
  // ---------------------------
  const $  = (s, c = document) => c.querySelector(s);
  const $$ = (s, c = document) => Array.from(c.querySelectorAll(s));
  const on = (el, ev, cb, opt) => el && el.addEventListener(ev, cb, opt);
  const delegate = (root, ev, sel, cb) => on(root, ev, e => {
    const t = e.target.closest(sel);
    if (t && root.contains(t)) cb(e, t);
  });

  const injectStyle = (css) => {
    const tag = document.createElement("style");
    tag.textContent = css;
    document.head.appendChild(tag);
    return tag;
  };

  // ---------------------------
  // Toast minimal
  // ---------------------------
  const ensureToastHost = () => {
    let host = $("#toast-host");
    if (!host) {
      host = document.createElement("div");
      host.id = "toast-host";
      Object.assign(host.style, {
        position: "fixed", zIndex: 9999, right: "16px", bottom: "16px",
        display: "flex", flexDirection: "column", gap: "10px", pointerEvents: "none"
      });
      document.body.appendChild(host);
    }
    return host;
  };

  const showToast = (msg, ok = true) => {
    const host = ensureToastHost();
    const item = document.createElement("div");
    item.textContent = msg;
    Object.assign(item.style, {
      pointerEvents: "auto",
      background: ok ? "#0A3D62" : "#b00020",
      color: "#fff",
      padding: "10px 14px",
      borderRadius: "10px",
      boxShadow: "0 6px 24px rgba(10,61,98,.25)",
      fontFamily: "system-ui,-apple-system,Segoe UI,Roboto,'Helvetica Neue',Arial,sans-serif",
      fontSize: "14px",
      opacity: "0",
      transform: "translateY(8px)",
      transition: "opacity .15s ease, transform .15s ease"
    });
    host.appendChild(item);
    requestAnimationFrame(() => {
      item.style.opacity = "1";
      item.style.transform = "translateY(0)";
    });
    setTimeout(() => {
      item.style.opacity = "0";
      item.style.transform = "translateY(8px)";
      setTimeout(() => item.remove(), 200);
    }, 1800);
  };

  // ---------------------------
  // Badge carrito
  // ---------------------------
  const getBadge = () => $(".cart-link .badge");
  const updateBadge = (count) => {
    const b = getBadge();
    if (!b) return;
    const n = Number.parseInt(count, 10);
    if (Number.isFinite(n)) b.textContent = String(n);
    else b.textContent = String((Number.parseInt(b.textContent || "0", 10) || 0) + 1);
  };

  // ---------------------------
  // 1) HERO con imagen real de Vestido Floral (sin tocar HTML)
  // ---------------------------
  const findVestidoFloralSrc = async () => {
    // 1) Si hay una <img> con alt "Vestido Floral", usa esa
    let img =
      $('img[alt*="Vestido Floral" i]') ||
      $$(".product img, img").find(i => /vestido.*floral/i.test(i.alt || ""));

    if (img && img.src) return img.src;

    // 2) Probar rutas comunes hasta que alguna CARGUE realmente
    const candidates = [
      "/assets/img/products/vestido-floral.jpg",
      "/img/products/vestido-floral.jpg",
      "/images/products/vestido-floral.jpg",
      "/assets/img/vestido_floral.jpg",
      "/img/vestido_floral.jpg",
      "/images/vestido_floral.jpg"
    ];

    const testLoad = (url) => new Promise(resolve => {
      const im = new Image();
      im.onload = () => resolve(url);
      im.onerror = () => resolve(null);
      im.src = url + "?v=" + Date.now(); // evita cache
    });

    for (const url of candidates) {
      const ok = await testLoad(url);
      if (ok) return ok;
    }
    return null;
  };

  const initHero = async () => {
    const hero = $(".hero");
    if (!hero) return;

    // CSS inyectado para layout y responsive
    injectStyle(`
      .hero{position:relative;overflow:hidden;text-align:left}
      .hero > *{position:relative;z-index:1}
      ._heroSide{
        position:absolute; top:0; right:0; bottom:0; width:50%;
        background:center/cover no-repeat; border-radius:inherit;
        filter:saturate(1.05) contrast(1.02);
      }
      .hero > *{max-width:46%}
      @media (max-width:900px){
        .hero{text-align:center}
        .hero > *{max-width:100%!important}
        ._heroSide{position:static!important;width:100%!important;height:240px!important;margin-top:12px}
      }
    `);

    // Crear panel derecho
    let side = hero.querySelector("._heroSide");
    if (!side) {
      side = document.createElement("div");
      side.className = "_heroSide";
      hero.appendChild(side);
    }

    // Buscar la imagen real
    const src = await findVestidoFloralSrc();
    if (src) {
      side.style.backgroundImage = `url("${src}")`;
    } else {
      // Fallback visual (no rompe nada)
      side.style.background =
        "linear-gradient(135deg, rgba(255,255,255,.1), rgba(255,255,255,.0)), url('https://images.unsplash.com/photo-1520975922284-5f1d7936f08f?q=80&w=1200') center/cover no-repeat";
    }
  };

  // ---------------------------
  // 2) Iconos en redes sociales del footer
  // ---------------------------
  const initSocialIcons = () => {
    const footer = $("footer");
    if (!footer) return;

    const icons = {
      facebook:
        "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'><rect width='24' height='24' rx='4' fill='%231877F2'/><path fill='white' d='M13 10h2.5l.5-3H13V5.5c0-.9.3-1.5 1.6-1.5H16V1.1C15.3 1 14.5 1 13.8 1 11.5 1 10 2.4 10 5v2H7.5v3H10v8h3v-8z'/></svg>",
      instagram:
        "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'><rect width='24' height='24' rx='6' fill='%23E1306C'/><circle cx='12' cy='12' r='5' fill='white'/><circle cx='12' cy='12' r='3' fill='%23E1306C'/><circle cx='18' cy='6' r='1.5' fill='white'/></svg>",
      tiktok:
        "data:image/svg+xml;utf8,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24'><rect width='24' height='24' rx='4' fill='black'/><path fill='white' d='M14 4v6c0 2.8-2.2 5-5 5-1.1 0-2-.3-2.8-.9v2.8c.8.4 1.8.6 2.8.6 3.9 0 7-3.1 7-7V9c1 .8 2.3 1.3 3.7 1.3V8.1C18.8 8 17 6.5 17 4h-3z'/></svg>"
    };

    const ensureStyle = () => injectStyle(`
      footer a._withIcon{display:inline-flex;align-items:center;gap:.5rem;padding:.25rem .5rem;border-radius:.5rem}
      footer a._withIcon:hover{background:rgba(255,255,255,.06)}
      footer a._withIcon img{width:22px;height:22px;border-radius:4px}
    `);
    ensureStyle();

    const allLinks = $$("a", footer);
    const findLink = (name, domain) =>
      allLinks.find(a =>
        (a.textContent || "").trim().toLowerCase() === name ||
        (a.href && a.href.includes(domain))
      );

    const pairs = [
      ["facebook", "facebook.com"],
      ["instagram", "instagram.com"],
      ["tiktok", "tiktok.com"]
    ];

    pairs.forEach(([name, domain]) => {
      const link = findLink(name, domain);
      if (!link) return;
      if (!link.classList.contains("_withIcon")) {
        const img = document.createElement("img");
        img.alt = name;
        img.src = icons[name];
        link.classList.add("_withIcon");
        link.prepend(img);
      }
    });
  };

  // ---------------------------
  // 3) ADD TO CART por AJAX
  // ---------------------------
  const serializeForm = (form) => {
    const fd = new FormData(form);
    const usp = new URLSearchParams();
    for (const [k, v] of fd.entries()) usp.append(k, v);
    usp.append("ajax", "1");
    return usp.toString();
  };

  const isAddToCartForm = (form) => {
    const act = (form.getAttribute("action") || "").toLowerCase();
    if (form.classList.contains("form-add-cart")) return true;
    return /carrito.*agregar|cart.*add/.test(act);
  };

  const postUrlencoded = async (url, body) => {
    const res = await fetch(url, {
      method: "POST",
      headers: { "Content-Type": "application/x-www-form-urlencoded; charset=UTF-8" },
      body
    });
    let data = null;
    const ct = res.headers.get("content-type") || "";
    if (ct.includes("application/json")) {
      data = await res.json().catch(() => null);
    } else {
      const txt = await res.text().catch(() => "");
      try { data = JSON.parse(txt); } catch { data = { ok: res.ok, text: txt }; }
    }
    return data || { ok: res.ok };
  };

  const initCartAjax = () => {
    // Formularios
    on(document, "submit", async e => {
      const form = e.target;
      if (!(form instanceof HTMLFormElement)) return;
      if (!isAddToCartForm(form)) return;

      e.preventDefault();
      try {
        const body = serializeForm(form);
        const url = form.getAttribute("action") || location.href;
        const data = await postUrlencoded(url, body);
        updateBadge(data && (data.cartCount ?? data.count));
        showToast("Producto agregado");
      } catch (err) {
        console.error("Add-to-cart AJAX error:", err);
        updateBadge(NaN);
        showToast("Agregado (sin conexión)", false);
      }
    });

    // Botones sueltos
    delegate(document, "click", "[data-add-cart]", async (e, btn) => {
      e.preventDefault();
      let form = btn.closest("form");
      if (form && isAddToCartForm(form)) {
        form.requestSubmit ? form.requestSubmit(btn) : form.submit();
        return;
      }
      const url = btn.getAttribute("data-url") || "/carrito/agregar";
      const params = new URLSearchParams();
      const pid = btn.getAttribute("data-id") || btn.getAttribute("data-product-id") || btn.value;
      if (pid) params.append("productId", pid);
      params.append("qty", btn.getAttribute("data-qty") || "1");
      params.append("ajax", "1");
      try {
        const data = await postUrlencoded(url, params.toString());
        updateBadge(data && (data.cartCount ?? data.count));
        showToast("Producto agregado");
      } catch (err) {
        console.error("Add-to-cart (btn) AJAX error:", err);
        updateBadge(NaN);
        showToast("Agregado (sin conexión)", false);
      }
    });
  };

  // ---------------------------
  // Init
  // ---------------------------
  on(document, "DOMContentLoaded", () => {
    initHero();
    initSocialIcons();
    initCartAjax();
  });
})();

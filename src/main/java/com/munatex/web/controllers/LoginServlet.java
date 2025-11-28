package com.manutex.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

@WebServlet(name="LoginServlet", urlPatterns={"/login"})
public class LoginServlet extends HttpServlet {

  private static final Set<String> USERS = new HashSet<>(Arrays.asList(
      "admin",
      "admin@manutex",
      "admin@munatex",
      "admin@munatex.com"
  ));

  @Override
  protected void doGet(HttpServletRequest req, HttpServletResponse resp)
      throws ServletException, IOException {
    // Pasamos 'next' a la vista por si lo quieres usar del lado servidor (opcional)
    String next = req.getParameter("next");
    req.setAttribute("next", next);
    req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
  }

  @Override
  protected void doPost(HttpServletRequest req, HttpServletResponse resp)
      throws ServletException, IOException {

    req.setCharacterEncoding("UTF-8");

    String email = trimLower(req.getParameter("email"));
    String pass  = req.getParameter("password");
    String next  = sanitizeNext(req.getParameter("next"), req.getContextPath());

    // === Simulación: acepta usuarios conocidos y pass 1234 ===
    if (email != null && !email.isBlank() && "1234".equals(pass) && USERS.contains(email)) {
      HttpSession session = req.getSession(true);

      // authUser = nombre de muestra (antes del @); userEmail = correo completo
      String display = email;
      int at = email.indexOf('@');
      if (at > 0) display = email.substring(0, at);

      session.setAttribute("authUser", display);
      session.setAttribute("userEmail", email);

      // Redirige al destino solicitado (checkout, carrito, etc.)
      resp.sendRedirect(req.getContextPath() + next);
      return;
    }

    // Credenciales inválidas: volver a login con error
    req.setAttribute("error", "Credenciales inválidas");
    // Conserva 'next' para que el intento siguiente respete el retorno
    req.setAttribute("next", req.getParameter("next"));
    req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, resp);
  }

  // ---- Helpers ----
  private static String trimLower(String s){
    return s == null ? null : s.trim().toLowerCase();
  }

  /**
   * Asegura que 'next':
   * - no incluya el contextPath (si viene, lo recorta),
   * - empiece con '/',
   * - en caso inválido, retorna '/'.
   */
  private static String sanitizeNext(String next, String ctx){
    if (next == null || next.isBlank()) return "/";
    // Si viene con el context path incluido, lo recortamos
    if (ctx != null && !ctx.isEmpty() && next.startsWith(ctx)) {
      next = next.substring(ctx.length());
    }
    // Debe ser relativo y comenzar con '/'
    if (!next.startsWith("/")) next = "/" + next;
    return next;
  }
}

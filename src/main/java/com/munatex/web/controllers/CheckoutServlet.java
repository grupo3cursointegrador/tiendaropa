package com.munatex.web.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.concurrent.ThreadLocalRandom;

@WebServlet(name = "CheckoutServlet", urlPatterns = {"/checkout"})
public class CheckoutServlet extends HttpServlet {
    @SuppressWarnings("unchecked")
    private Map<Integer, CartServlet.CartItem> getCart(HttpSession s) {
        Object ok = s.getAttribute("cart");
        if (ok == null) {
            Map<Integer, CartServlet.CartItem> cart = new LinkedHashMap<>();
            s.setAttribute("cart", cart);
            return cart;
        }
        return (Map<Integer, CartServlet.CartItem>) ok;
    }

    /** Normaliza valores permitidos de método de pago */
    private String normalizePay(String pay) {
        if (pay == null) return null;
        switch (pay) {
            case "card":
            case "debit":
            case "yape":
            case "plin":
            case "cod":
                return pay;
            default:
                return null;
        }
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(true);

        // Exigir login para ver checkout
        if (session.getAttribute("authUser") == null) {
            session.setAttribute("next", "/checkout"); // volver aquí tras login
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Map<Integer, CartServlet.CartItem> cart = getCart(session);
        if (cart.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/productos");
            return;
        }

        // Permitir cambiar método por query (?pay=card|debit|yape|plin|cod)
        String qPay = normalizePay(req.getParameter("pay"));
        if (qPay != null) {
            session.setAttribute("paymentMethod", qPay);
        }

        // Si no hay método en sesión, por defecto tarjeta de crédito
        if (session.getAttribute("paymentMethod") == null) {
            session.setAttribute("paymentMethod", "card");
        }

        req.getRequestDispatcher("/WEB-INF/jsp/checkout.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(true);

        // Exigir login también al confirmar pago
        if (session.getAttribute("authUser") == null) {
            session.setAttribute("next", "/checkout");
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Map<Integer, CartServlet.CartItem> cart = getCart(session);
        if (cart.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/productos");
            return;
        }

        // Permitir que el POST cambie/defina el método (por UX)
        String postedPay = normalizePay(req.getParameter("pay"));
        if (postedPay != null) {
            session.setAttribute("paymentMethod", postedPay);
        }

        String method = (String) session.getAttribute("paymentMethod");
        if (method == null) method = "card";

        // ---- Validaciones (simulación) ----
        boolean ok = true;
        String error = null;

        if ("card".equals(method) || "debit".equals(method)) {
            String holder = req.getParameter("holder");
            String number = req.getParameter("number");
            String expiry = req.getParameter("expiry");
            String cvv = req.getParameter("cvv");
            if (holder == null || holder.isBlank() ||
                number == null || number.replaceAll("\\s+","").length() < 13 ||
                expiry == null || !expiry.matches("\\d{2}/\\d{2}") ||
                cvv == null || !cvv.matches("\\d{3,4}")) {
                ok = false;
                error = "Completa los datos de la tarjeta correctamente.";
            }
        } else if ("yape".equals(method) || "plin".equals(method)) {
            String ref = req.getParameter("transfer_ref");
            if (ref == null || ref.trim().length() < 6) {
                ok = false;
                error = "Ingresa la referencia/ID de transferencia (mín. 6 caracteres).";
            }
        } else if ("cod".equals(method)) {
            // Contraentrega sin validación adicional
        } else {
            ok = false;
            error = "Método de pago inválido.";
        }

        if (!ok) {
            req.setAttribute("error", error);
            req.getRequestDispatcher("/WEB-INF/jsp/checkout.jsp").forward(req, resp);
            return;
        }

        // ---- Simular orden exitosa ----
        String orderNumber = "MX-" + (100000 + ThreadLocalRandom.current().nextInt(900000));
        session.setAttribute("orderNumber", orderNumber);

        // Limpiar carrito y contador
        cart.clear();
        session.setAttribute("cartCount", 0);

        // Mostrar confirmación
        req.getRequestDispatcher("/WEB-INF/jsp/order_success.jsp").forward(req, resp);
    }
}

package com.manutex.web;
import com.manutex.web.model.CartItem;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Map;

@WebServlet(name="ViewCartServlet", urlPatterns={"/cart"})
public class ViewCartServlet extends HttpServlet {
  @Override
  protected void doGet(HttpServletRequest req, HttpServletResponse resp)
      throws ServletException, IOException {
    HttpSession session = req.getSession(true);
    @SuppressWarnings("unchecked")
    Map<Integer, CartItem> cart = (Map<Integer, CartItem>) session.getAttribute("cart");
    req.setAttribute("cart", cart);

    // ✅ Ruta correcta según tu estructura
    req.getRequestDispatcher("/WEB-INF/jsp/cart.jsp").forward(req, resp);
  }
}

package com.munatex.web.controllers;

import com.munatex.web.models.Product;
import com.munatex.web.utils.DataStore;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;

@WebServlet(name="ProductServlet", urlPatterns={"/productos"})
public class ProductServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String idParam = req.getParameter("id");
        if (idParam != null) {
            int id = Integer.parseInt(idParam);
            Product p = DataStore.getProductById(id);
            if (p == null) {
                resp.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
            req.setAttribute("product", p);
            req.getRequestDispatcher("/WEB-INF/jsp/product.jsp").forward(req, resp);
            return;
        }

        // ====== LISTADO (con búsqueda y orden) ======
        String q    = req.getParameter("q");        // texto de búsqueda
        String sort = req.getParameter("sort");     // featured | price_asc | price_desc | name_az

        // Usamos una copia para poder filtrar/ordenar sin tocar el DataStore
        List<Product> list = new ArrayList<>(DataStore.getProducts());

        // --- filtro por nombre (case-insensitive) ---
        if (q != null && !q.trim().isEmpty()) {
            String ql = q.trim().toLowerCase();
            list.removeIf(p -> p.getName() == null || !p.getName().toLowerCase().contains(ql));
        }

        // --- ordenamiento ---
        if ("price_asc".equalsIgnoreCase(sort)) {
            list.sort(Comparator.comparingDouble(Product::getPrice));
        } else if ("price_desc".equalsIgnoreCase(sort)) {
            list.sort(Comparator.comparingDouble(Product::getPrice).reversed());
        } else if ("name_az".equalsIgnoreCase(sort)) {
            list.sort(Comparator.comparing(p -> p.getName().toLowerCase()));
        } else {
            // featured / default
            try {
                list.sort(Comparator.comparingInt(Product::getId));
            } catch (Exception ignored) {}
        }

        // Pasar valores para que la vista mantenga el estado
        req.setAttribute("q", q == null ? "" : q);
        req.setAttribute("sort", (sort == null || sort.isBlank()) ? "featured" : sort);

        req.setAttribute("products", list);
        req.getRequestDispatcher("/WEB-INF/jsp/products.jsp").forward(req, resp);
    }
}

package com.munatex.web.controllers;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/** Mapea /nosotros y hace forward al JSP dentro de WEB-INF. */
@WebServlet(name = "AboutServlet", urlPatterns = {"/nosotros"})
public class AboutServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("active", "about"); // para resaltar el menú
        req.getRequestDispatcher("/WEB-INF/jsp/about.jsp").forward(req, resp);
    }
}

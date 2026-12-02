package org.example.data;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.business.Product;
import org.example.util.CookieUtil;

import java.io.IOException;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;

public class ProductsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<Product> products = ProductIO.getProducts();

        HttpSession session = request.getSession();
        session.setAttribute("products", products);

        String firstNameCookie = CookieUtil.getCookieValue(
                request.getCookies(), "firstName");

        if (firstNameCookie != null && !firstNameCookie.isEmpty()) {
            try {
                String firstName = URLDecoder.decode(
                        firstNameCookie, StandardCharsets.UTF_8);

                request.setAttribute("welcomeName", firstName);
            } catch (IllegalArgumentException e) {
                request.setAttribute("welcomeName", firstNameCookie);
            }
        }

        request.getRequestDispatcher("/index.jsp")
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}
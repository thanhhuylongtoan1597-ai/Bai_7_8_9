
package org.example.data;

import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import org.example.business.*;

public class CartServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        ServletContext sc = getServletContext();

        String action = request.getParameter("action");

        if (action == null) {
            action = "cart";
        }

        String url = "/loadProducts";

        if (action.equals("shop")) {

            url = "/loadProducts";

        } else if (action.equals("cart") || action.equals("update")) {

            String productCode = request.getParameter("productCode");
            String quantityString = request.getParameter("quantity");

            HttpSession session = request.getSession();

            Cart cart = (Cart) session.getAttribute("cart");

            if (cart == null) {
                cart = new Cart();
            }

            int quantity = 1;

            if (quantityString != null) {
                try {
                    quantity = Integer.parseInt(quantityString);

                    if (quantity < 0) {
                        request.setAttribute("message",
                                "Quantity cannot be negative.");

                        sc.getRequestDispatcher("/cart.jsp")
                                .forward(request, response);
                        return;
                    }

                } catch (NumberFormatException e) {
                    request.setAttribute("message",
                            "Invalid quantity.");

                    sc.getRequestDispatcher("/cart.jsp")
                            .forward(request, response);
                    return;
                }
            }

            Product product = ProductIO.getProduct(productCode);

            if (product != null) {

                LineItem lineItem = new LineItem();

                lineItem.setProduct(product);
                lineItem.setQuantity(quantity);

                if (quantity == 0) {
                    cart.removeItem(lineItem);

                } else if (action.equals("update")) {
                    cart.updateItem(lineItem);

                } else {
                    cart.addItem(lineItem);
                }
            }

            session.setAttribute("cart", cart);

            url = "/cart.jsp";

        } else if (action.equals("checkout")) {

            url = "/checkout.jsp";

        } else if (action.equals("cancel")) {

            HttpSession session = request.getSession();
            session.removeAttribute("cart");

            url = "/loadProducts";
        }

        sc.getRequestDispatcher(url).forward(request, response);
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        doPost(request, response);
    }
}

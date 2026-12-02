package org.example.download;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

import org.example.business.Product;
import org.example.business.User;
import org.example.data.ProductIO;
import org.example.util.CookieUtil;

import java.io.IOException;

public class DownloadServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String url = "/index.jsp";

        if (action == null) {
            action = "viewAlbums";
        }

        switch (action) {

            case "viewAlbums":
                url = "/index.jsp";
                break;

            case "checkUser":
                url = checkUser(request, response);
                break;

            case "registerUser":
                url = registerUser(request, response);
                break;

            case "viewCookies":
                url = "/view_cookies.jsp";
                break;

            case "deleteCookies":
                url = deleteCookies(request, response);
                break;
        }

        getServletContext()
                .getRequestDispatcher(url)
                .forward(request, response);
    }

    private String checkUser(HttpServletRequest request,
                             HttpServletResponse response) {

        String productCode =
                request.getParameter("productCode");

        Product product =
                ProductIO.getProduct(productCode);

        if (product == null) {
            return "/index.jsp";
        }

        HttpSession session = request.getSession();

        session.setAttribute("product", product);

        String email = CookieUtil.getCookieValue(
                request.getCookies(), "userEmail");

        if (email == null || email.isEmpty()) {
            return "/register.jsp";
        }

        return "/download.jsp";
    }

    private String registerUser(HttpServletRequest request,
                                HttpServletResponse response) {

        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");

        HttpSession session = request.getSession();

        Product product =
                (Product) session.getAttribute("product");

        if (product == null) {
            return "/index.jsp";
        }

        if (email == null || email.isBlank()) {
            request.setAttribute("message",
                    "Please enter your email.");
            return "/register.jsp";
        }

        User user = new User(firstName, lastName, email);

        session.setAttribute("user", user);

        Cookie emailCookie = new Cookie("userEmail", email);

        emailCookie.setMaxAge(60 * 60 * 24 * 365 * 3);

        emailCookie.setPath(request.getContextPath() + "/");

        emailCookie.setHttpOnly(true);

        response.addCookie(emailCookie);

        return "/download.jsp";
    }

    private String deleteCookies(HttpServletRequest request,
                                 HttpServletResponse response) {

        Cookie emailCookie = new Cookie("userEmail", "");

        emailCookie.setMaxAge(0);
        emailCookie.setPath(request.getContextPath() + "/");
        emailCookie.setHttpOnly(true);

        response.addCookie(emailCookie);

        HttpSession session = request.getSession(false);

        if (session != null) {
            session.removeAttribute("user");
            session.removeAttribute("product");
        }

        return "/delete_cookies.jsp";
    }
}
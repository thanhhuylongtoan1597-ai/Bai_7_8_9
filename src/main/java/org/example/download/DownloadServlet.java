
package org.example.download;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

import org.example.business.Product;
import org.example.business.User;
import org.example.data.ProductIO;
import org.example.util.CookieUtil;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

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

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");
        String url = "/loadProducts";

        if (action == null) {
            action = "viewAlbums";
        }

        switch (action) {

            case "viewAlbums":
                url = "/loadProducts";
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
            return "/loadProducts";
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
            return "/loadProducts";
        }

        if (firstName == null || firstName.isBlank()
                || lastName == null || lastName.isBlank()
                || email == null || email.isBlank()) {

            request.setAttribute("message",
                    "Please fill out all fields.");

            return "/register.jsp";
        }

        User user = new User(firstName, lastName, email);

        session.setAttribute("user", user);

        Cookie emailCookie = new Cookie("userEmail", email);

        emailCookie.setMaxAge(60 * 60 * 24 * 365 * 3);
        emailCookie.setPath(request.getContextPath() + "/");
        emailCookie.setHttpOnly(true);

        response.addCookie(emailCookie);

        String encodedFirstName = URLEncoder.encode(
                firstName, StandardCharsets.UTF_8);

        Cookie firstNameCookie =
                new Cookie("firstName", encodedFirstName);

        firstNameCookie.setMaxAge(60 * 60 * 24 * 365 * 3);
        firstNameCookie.setPath(request.getContextPath() + "/");
        firstNameCookie.setHttpOnly(true);

        response.addCookie(firstNameCookie);

        return "/download.jsp";
    }

    private String deleteCookies(HttpServletRequest request,
                                 HttpServletResponse response) {

        Cookie emailCookie = new Cookie("userEmail", "");

        emailCookie.setMaxAge(0);
        emailCookie.setPath(request.getContextPath() + "/");
        emailCookie.setHttpOnly(true);
        response.addCookie(emailCookie);

        Cookie firstNameCookie = new Cookie("firstName", "");

        firstNameCookie.setMaxAge(0);
        firstNameCookie.setPath(request.getContextPath() + "/");
        firstNameCookie.setHttpOnly(true);
        response.addCookie(firstNameCookie);

        HttpSession session = request.getSession(false);

        if (session != null) {
            session.removeAttribute("user");
            session.removeAttribute("product");
        }

        return "/delete_cookies.jsp";
    }
}

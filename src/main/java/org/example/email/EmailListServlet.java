
package org.example.email;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.example.business.User;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Date;

public class EmailListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        User user = (User) session.getAttribute("emailUser");

        request.setAttribute("user", user);

        request.getRequestDispatcher("/email/index.jsp")
                .forward(request, response);
    }

    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();

        String action = request.getParameter("action");

        if ("return".equals(action)) {
            doGet(request, response);
            return;
        }

        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String email = request.getParameter("email");

        User user = new User();
        user.setFirstName(firstName);
        user.setLastName(lastName);
        user.setEmail(email);

        request.setAttribute("user", user);

        if (firstName == null || firstName.isBlank()
                || lastName == null || lastName.isBlank()
                || email == null || email.isBlank()) {

            request.setAttribute("message",
                    "Please fill out all fields.");

            request.getRequestDispatcher("/email/index.jsp")
                    .forward(request, response);

            return;
        }


        Date currentDate = new Date();
        request.setAttribute("currentDate", currentDate);

        ArrayList<User> users =
                (ArrayList<User>) session.getAttribute("users");

        if (users == null) {
            users = new ArrayList<>();
        }

        users.add(user);

        session.setAttribute("users", users);

        request.getRequestDispatcher("/email/thanks.jsp")
                .forward(request, response);
    }
}

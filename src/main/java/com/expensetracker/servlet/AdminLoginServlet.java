
package com.expensetracker.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/admin-login")
public class AdminLoginServlet extends HttpServlet {

    private static final String ADMIN_EMAIL =
            "admin@expensetracker.com";

    private static final String ADMIN_PASSWORD =
            "Admin@123";

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (ADMIN_EMAIL.equals(email)
                && ADMIN_PASSWORD.equals(password)) {

            HttpSession session = request.getSession();
            session.setAttribute("admin", "admin");

            response.sendRedirect(
                request.getContextPath() + "/admin-dashboard"
            );

        } else {

            request.setAttribute("error",
                    "Invalid Admin Email or Password");

            request.setAttribute("loginMode", "admin");

            request.getRequestDispatcher("/login.jsp")
                    .forward(request, response);
        }
    }
}

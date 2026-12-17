
package com.expensetracker.servlet;

import java.io.IOException;

import com.expensetracker.DAO.UserDAO;
import com.expensetracker.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword =
            request.getParameter("confirmPassword");

        if (name == null || email == null || password == null ||
            confirmPassword == null ||
            name.isBlank() || email.isBlank() ||
            password.isBlank()) {

            request.setAttribute("error", "All fields are required.");
            request.getRequestDispatcher("register.jsp")
                   .forward(request, response);
            return;
        }

        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Passwords do not match.");
            request.getRequestDispatcher("register.jsp")
                   .forward(request, response);
            return;
        }

        if (password.length() < 8) {
            request.setAttribute("error",
                "Password must contain at least 8 characters.");
            request.getRequestDispatcher("register.jsp")
                   .forward(request, response);
            return;
        }

        User user = new User(name, email, password);

        UserDAO dao = new UserDAO();

        if (dao.register(user)) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp?registered=true");

        } else {

            request.setAttribute("error",
                "Registration failed. Email may already exist.");

            request.getRequestDispatcher("register.jsp")
                   .forward(request, response);
        }
    }
}

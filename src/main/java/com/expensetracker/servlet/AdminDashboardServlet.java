
package com.expensetracker.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.expensetracker.DAO.AdminDAO;

@WebServlet("/admin-dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private AdminDAO dao = new AdminDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                session.getAttribute("admin") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );
            return;
        }

        try {

            request.setAttribute(
                "totalUsers", dao.getTotalUsers()
            );

            request.setAttribute(
                "totalExpenses", dao.getTotalExpenses()
            );

            request.setAttribute(
                "totalAmount", dao.getTotalAmount()
            );

            request.getRequestDispatcher(
                "/WEB-INF/views/admin-dashboard.jsp"
            ).forward(request, response);

        } catch (Exception e) {
            throw new ServletException(
                "Unable to load admin dashboard", e
            );
        }
    }
}


package com.expensetracker.servlet;

import java.io.IOException;
import java.sql.Date;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.expensetracker.DAO.AdminDAO;

@WebServlet("/admin-expenses")
public class AdminExpenseServlet extends HttpServlet {

    private AdminDAO dao = new AdminDAO();

    private boolean checkAdmin(HttpServletRequest request,
            HttpServletResponse response) throws IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
                session.getAttribute("admin") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );

            return false;
        }

        return true;
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        if (!checkAdmin(request, response)) return;

        try {

            String action = request.getParameter("action");

            if ("edit".equals(action)) {

                int id = Integer.parseInt(
                    request.getParameter("id")
                );

                request.setAttribute(
                    "expense", dao.getExpenseById(id)
                );

                request.getRequestDispatcher(
                    "/WEB-INF/views/edit-admin-expense.jsp"
                ).forward(request, response);

            } else {

                request.setAttribute(
                    "expenses", dao.getAllExpenses()
                );

                request.setAttribute(
                    "users", dao.getAllUsers()
                );

                request.getRequestDispatcher(
                    "/WEB-INF/views/admin-expenses.jsp"
                ).forward(request, response);
            }

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        if (!checkAdmin(request, response)) return;

        try {

            request.setCharacterEncoding("UTF-8");

            String action = request.getParameter("action");

            if ("add".equals(action)) {

                int userId = Integer.parseInt(
                    request.getParameter("userId")
                );

                String title = request.getParameter("title");
                double amount = Double.parseDouble(
                    request.getParameter("amount")
                );

                String category =
                    request.getParameter("category");

                Date expenseDate = Date.valueOf(
                    request.getParameter("expenseDate")
                );

                String description =
                    request.getParameter("description");

                if (title == null || title.trim().isEmpty()
                        || category == null || category.trim().isEmpty()
                        || amount <= 0) {

                    throw new ServletException(
                        "Please enter valid expense details."
                    );
                }

                dao.addExpense(userId, title.trim(), amount,
                        category, expenseDate, description);

            } else if ("update".equals(action)) {

                int id = Integer.parseInt(
                    request.getParameter("id")
                );

                String title = request.getParameter("title");

                double amount = Double.parseDouble(
                    request.getParameter("amount")
                );

                String category =
                    request.getParameter("category");

                Date expenseDate = Date.valueOf(
                    request.getParameter("expenseDate")
                );

                String description =
                    request.getParameter("description");

                if (title == null || title.trim().isEmpty()
                        || category == null || category.trim().isEmpty()
                        || amount <= 0) {

                    throw new ServletException(
                        "Please enter valid expense details."
                    );
                }

                dao.updateExpense(id, title.trim(), amount,
                        category, expenseDate, description);

            } else if ("delete".equals(action)) {

                int id = Integer.parseInt(
                    request.getParameter("id")
                );

                dao.deleteExpense(id);

            } else {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST
                );
                return;
            }

            response.sendRedirect(
                request.getContextPath() + "/admin-expenses"
            );

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}

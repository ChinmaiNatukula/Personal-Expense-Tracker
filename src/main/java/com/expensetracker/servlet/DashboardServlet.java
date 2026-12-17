
package com.expensetracker.servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.expensetracker.model.User;
import com.expensetracker.model.Expense;
import com.expensetracker.DAO.ExpenseDAO;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        ExpenseDAO dao = new ExpenseDAO();

        double total = dao.getTotal(user.getId());
        double monthly = dao.getMonthlyTotal(user.getId());

        List<Expense> expenses = dao.getExpenses(user.getId());

        request.setAttribute("total", total);
        request.setAttribute("monthly", monthly);
        request.setAttribute("expenses", expenses);

        request.getRequestDispatcher("dashboard.jsp")
               .forward(request, response);
    }
}

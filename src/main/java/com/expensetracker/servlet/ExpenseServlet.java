
package com.expensetracker.servlet;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.expensetracker.DAO.ExpenseDAO;
import com.expensetracker.model.Expense;
import com.expensetracker.model.User;

@WebServlet("/expense")
public class ExpenseServlet extends HttpServlet {

    private ExpenseDAO dao = new ExpenseDAO();

    // Check whether user is logged in
    private boolean checkLogin(HttpServletRequest request,
                               HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp"
            );

            return false;
        }

        return true;
    }

    // DISPLAY, ADD FORM, EDIT FORM AND DELETE
    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        if (!checkLogin(request, response)) {
            return;
        }

        User user = (User) request.getSession().getAttribute("user");

        String action = request.getParameter("action");

        // ADD EXPENSE FORM
        if ("add".equals(action)) {

            request.getRequestDispatcher(
                "/WEB-INF/views/expense-form.jsp"
            ).forward(request, response);
        }

        // EDIT EXPENSE FORM
        else if ("edit".equals(action)) {

            try {
                int id = Integer.parseInt(request.getParameter("id"));

                Expense expense = dao.getExpenseById(id, user.getId());

                if (expense == null) {
                    response.sendError(
                        HttpServletResponse.SC_NOT_FOUND,
                        "Expense not found"
                    );
                    return;
                }

                request.setAttribute("expense", expense);

                request.getRequestDispatcher(
                    "/WEB-INF/views/edit-expense.jsp"
                ).forward(request, response);

            } catch (NumberFormatException e) {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid expense ID"
                );
            }
        }

        // DELETE EXPENSE
        else if ("delete".equals(action)) {

            try {
                int id = Integer.parseInt(request.getParameter("id"));

                boolean deleted = dao.deleteExpense(id, user.getId());

                if (!deleted) {
                    request.setAttribute(
                        "error", "Unable to delete expense."
                    );
                }

                showExpenses(request, response, user);

            } catch (NumberFormatException e) {

                response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid expense ID"
                );
            }
        }

        // DISPLAY EXPENSES
        else {

            showExpenses(request, response, user);
        }
    }

    // FETCH AND DISPLAY EXPENSES
    private void showExpenses(HttpServletRequest request,
                              HttpServletResponse response,
                              User user)
            throws ServletException, IOException {

        List<Expense> expenses = dao.getExpenses(user.getId());

        request.setAttribute("expenses", expenses);

        request.getRequestDispatcher(
            "/WEB-INF/views/expenses.jsp"
        ).forward(request, response);
    }

    // ADD AND UPDATE EXPENSE
    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        if (!checkLogin(request, response)) {
            return;
        }

        User user = (User) request.getSession().getAttribute("user");

        String action = request.getParameter("action");

        try {
            String title = request.getParameter("title");
            String amountText = request.getParameter("amount");
            String category = request.getParameter("category");
            String dateText = request.getParameter("expenseDate");
            String description = request.getParameter("description");

            // VALIDATION
            if (title == null || title.isBlank()
                    || amountText == null || amountText.isBlank()
                    || category == null || category.isBlank()
                    || dateText == null || dateText.isBlank()) {

                throw new IllegalArgumentException(
                    "Please fill all required fields."
                );
            }

            double amount = Double.parseDouble(amountText);

            if (!Double.isFinite(amount) || amount <= 0) {
                throw new IllegalArgumentException(
                    "Please enter a valid amount."
                );
            }

            Date expenseDate = Date.valueOf(dateText);

            Expense e = new Expense();

            e.setUserId(user.getId());
            e.setTitle(title.trim());
            e.setAmount(amount);
            e.setCategory(category);
            e.setExpenseDate(expenseDate);
            e.setDescription(description);

            // UPDATE EXISTING EXPENSE
            if ("update".equals(action)) {

                int id = Integer.parseInt(request.getParameter("id"));

                e.setId(id);

                boolean updated = dao.updateExpense(e, user.getId());

                if (updated) {

                    response.sendRedirect(
                        request.getContextPath() + "/expense?action=list"
                    );

                } else {

                    request.setAttribute(
                        "error", "Unable to update expense. Please try again."
                    );

                    request.setAttribute(
                        "expense", dao.getExpenseById(id, user.getId())
                    );

                    request.getRequestDispatcher(
                        "/WEB-INF/views/edit-expense.jsp"
                    ).forward(request, response);
                }
            }

            // ADD NEW EXPENSE
            else {

                boolean saved = dao.addExpense(e);

                if (saved) {

                    response.sendRedirect(
                        request.getContextPath() + "/expense?action=list"
                    );

                } else {

                    request.setAttribute(
                        "error", "Unable to save expense. Please try again."
                    );

                    request.getRequestDispatcher(
                        "/WEB-INF/views/expense-form.jsp"
                    ).forward(request, response);
                }
            }

        } catch (IllegalArgumentException e) {

            request.setAttribute("error", e.getMessage());

            if ("update".equals(action)) {

                try {
                    int id = Integer.parseInt(request.getParameter("id"));

                    Expense existing = dao.getExpenseById(id, user.getId());

                    if (existing == null) {
                        response.sendError(
                            HttpServletResponse.SC_NOT_FOUND,
                            "Expense not found"
                        );
                        return;
                    }

                    request.setAttribute("expense", existing);

                } catch (NumberFormatException ex) {
                    response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid expense ID"
                    );
                    return;
                }

                request.getRequestDispatcher(
                    "/WEB-INF/views/edit-expense.jsp"
                ).forward(request, response);

            } else {

                request.getRequestDispatcher(
                    "/WEB-INF/views/expense-form.jsp"
                ).forward(request, response);
            }
        }
    }
}

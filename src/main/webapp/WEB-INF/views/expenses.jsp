
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.expensetracker.model.User" %>
<%@ page import="com.expensetracker.model.Expense" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    List<Expense> expenses =
        (List<Expense>) request.getAttribute("expenses");

    if (expenses == null) {
        response.sendRedirect(
            request.getContextPath() + "/expense?action=list"
        );
        return;
    }

    String context = request.getContextPath();

    double total = 0;

    for (Expense e : expenses) {
        total += e.getAmount();
    }

    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Expenses | Expense Tracker</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 30px;
        }

        .main-content {
            max-width: 1100px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.08);
            overflow-x: auto;
        }

        h1 {
            color: #273c75;
        }

        .add-btn {
            display: inline-block;
            background: #27ae60;
            color: white;
            padding: 11px 18px;
            text-decoration: none;
            border-radius: 6px;
        }

        .expense-summary {
            background: #eef2ff;
            padding: 15px;
            margin: 20px 0;
            border-radius: 8px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            min-width: 750px;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
        }

        th {
            background: #273c75;
            color: white;
        }

        .edit-btn {
            background: #2980b9;
            color: white;
            padding: 7px 12px;
            text-decoration: none;
            border-radius: 5px;
        }

        .delete-btn {
            background: #e74c3c;
            color: white;
            padding: 7px 12px;
            text-decoration: none;
            border-radius: 5px;
        }

        .error {
            color: red;
        }

        .back-link {
            display: inline-block;
            margin-top: 20px;
        }
    </style>
</head>

<body>

<div class="main-content">

    <h1>My Expenses</h1>

    <p>Welcome, <%= user.getName() %>!</p>
    <p>Manage all your expenses here.</p>

    <a class="add-btn" href="<%= context %>/expense?action=add">
        + Add Expense
    </a>

    <% if (error != null) { %>
        <p class="error"><%= error %></p>
    <% } %>

    <div class="expense-summary">
        <h3>Total Expenses</h3>
        <h2>₹ <%= String.format("%.2f", total) %></h2>
    </div>

    <h2>Expense History</h2>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Category</th>
                <th>Amount</th>
                <th>Date</th>
                <th>Description</th>
                <th>Actions</th>
            </tr>
        </thead>

        <tbody>

        <% if (!expenses.isEmpty()) {
               for (Expense e : expenses) {
        %>

            <tr>
                <td><%= e.getId() %></td>
                <td><%= e.getTitle() %></td>
                <td><%= e.getCategory() %></td>
                <td>₹ <%= String.format("%.2f", e.getAmount()) %></td>
                <td><%= e.getExpenseDate() %></td>

                <td>
                    <%= e.getDescription() == null ||
                         e.getDescription().isBlank()
                         ? "-"
                         : e.getDescription() %>
                </td>

                <td>
                    <a class="edit-btn"
                       href="<%= context %>/expense?action=edit&id=<%= e.getId() %>">
                        Edit
                    </a>

                    <a class="delete-btn"
                       href="<%= context %>/expense?action=delete&id=<%= e.getId() %>"
                       onclick="return confirm('Are you sure you want to delete this expense?');">
                        Delete
                    </a>
                </td>
            </tr>

        <%
               }
           } else {
        %>

            <tr>
                <td colspan="7">
                    No expenses found. Please add your first expense.
                </td>
            </tr>

        <% } %>

        </tbody>
    </table>

    <a class="back-link" href="<%= context %>/dashboard">
        ← Back to Dashboard
    </a>

</div>

</body>
</html>

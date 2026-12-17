
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.expensetracker.model.User" %>
<%@ page import="com.expensetracker.model.Expense" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    Expense expense = (Expense) request.getAttribute("expense");

    if (expense == null) {
        response.sendRedirect(
            request.getContextPath() + "/expense?action=list"
        );
        return;
    }

    String context = request.getContextPath();
    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Expense</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            padding: 30px;
        }

        .container {
            max-width: 550px;
            margin: auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #273c75;
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        input, select, textarea {
            width: 100%;
            padding: 11px;
            margin-top: 7px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
        }

        button {
            width: 100%;
            padding: 12px;
            margin-top: 22px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        button:hover {
            background: #1d4ed8;
        }

        .back {
            display: block;
            text-align: center;
            margin-top: 18px;
            color: #2563eb;
            text-decoration: none;
        }

        .error {
            color: red;
            text-align: center;
        }
    </style>
</head>

<body>

<div class="container">

    <h2>Edit Expense</h2>

    <% if (error != null) { %>
        <p class="error"><%= error %></p>
    <% } %>

    <form action="<%= context %>/expense" method="post">

        <input type="hidden" name="action" value="update">

        <input type="hidden" name="id"
               value="<%= expense.getId() %>">

        <label>Expense Title</label>
        <input type="text"
               name="title"
               value="<%= expense.getTitle() %>"
               required>

        <label>Amount</label>
        <input type="number"
               name="amount"
               step="0.01"
               min="0.01"
               value="<%= expense.getAmount() %>"
               required>

        <label>Category</label>

        <select name="category" required>

            <%
                String[] categories = {
                    "Food", "Shopping", "Travel", "Education",
                    "Health", "Bills", "Entertainment", "Other"
                };

                for (String category : categories) {
            %>

                <option value="<%= category %>"
                    <%= category.equals(expense.getCategory())
                        ? "selected" : "" %>>
                    <%= category %>
                </option>

            <% } %>

        </select>

        <label>Date</label>
        <input type="date"
               name="expenseDate"
               value="<%= expense.getExpenseDate() %>"
               required>

        <label>Description</label>
        <textarea name="description" rows="4"><%=
            expense.getDescription() == null
                ? ""
                : expense.getDescription()
        %></textarea>

        <button type="submit">Update Expense</button>

    </form>

    <a class="back"
       href="<%= context %>/expense?action=list">
        Back to My Expenses
    </a>

</div>

</body>
</html>


<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.expensetracker.model.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect(
            request.getContextPath() + "/login.jsp"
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
    <title>Add Expense | Expense Tracker</title>

    <link rel="stylesheet"
          href="<%= context %>/css/style.css">

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            margin: 0;
            padding: 30px;
        }

        .expense-form-card {
            max-width: 500px;
            margin: 30px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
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

        textarea {
            min-height: 80px;
        }

        button {
            width: 100%;
            padding: 12px;
            margin-top: 20px;
            background: #273c75;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        button:hover {
            background: #192a56;
        }

        .error {
            color: red;
            text-align: center;
        }

        .back-link {
            display: block;
            margin-top: 20px;
            text-align: center;
        }
    </style>
</head>

<body>

<div class="expense-form-card">

    <h2>Add New Expense</h2>

    <p>Enter your expense details below.</p>

    <% if (error != null) { %>
        <p class="error"><%= error %></p>
    <% } %>

    <form action="<%= context %>/expense" method="post">

        <label>Expense Title</label>
        <input type="text"
               name="title"
               placeholder="Example: Shopping"
               required>

        <label>Amount (₹)</label>
        <input type="number"
               name="amount"
               placeholder="Enter amount"
               min="0.01"
               max="99999999.99"
               step="0.01"
               required>

        <label>Category</label>

        <select name="category" required>
            <option value="">Select Category</option>
            <option value="Food">Food</option>
            <option value="Shopping">Shopping</option>
            <option value="Travel">Travel</option>
            <option value="Education">Education</option>
            <option value="Health">Health</option>
            <option value="Bills">Bills</option>
            <option value="Entertainment">Entertainment</option>
            <option value="Other">Other</option>
        </select>

        <label>Expense Date</label>
        <input type="date"
               name="expenseDate"
               required>

        <label>Description</label>
        <textarea name="description"
                  placeholder="Enter description"></textarea>

        <button type="submit">Save Expense</button>

    </form>

    <a class="back-link"
       href="<%= context %>/expense?action=list">
        Back to My Expenses
    </a>

    <a class="back-link"
       href="<%= context %>/dashboard">
        Back to Dashboard
    </a>

</div>

</body>
</html>

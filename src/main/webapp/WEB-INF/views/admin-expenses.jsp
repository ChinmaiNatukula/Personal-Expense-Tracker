
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Expense Management</title>

<style>
body {
    font-family: Arial;
    background: #f4f6fb;
    padding: 25px;
}

.container {
    background: white;
    padding: 25px;
    border-radius: 12px;
    margin-bottom: 25px;
}

input, select, textarea {
    padding: 10px;
    width: 100%;
    margin: 8px 0 16px;
    border: 1px solid #ccc;
    border-radius: 5px;
}

button {
    padding: 10px 18px;
    background: #5145cd;
    color: white;
    border: none;
    border-radius: 5px;
    cursor: pointer;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th, td {
    padding: 12px;
    border-bottom: 1px solid #ddd;
    text-align: left;
}

th {
    background: #171d35;
    color: white;
}

.edit {
    color: #3498db;
}

.delete {
    background: #e74c3c;
}
</style>
</head>

<body>

<a href="<%= request.getContextPath() %>/admin-dashboard">
    &larr; Back to Admin Dashboard
</a>

<div class="container">

<h2>Add Expense for User</h2>

<form action="<%= request.getContextPath() %>/admin-expenses"
      method="post">

    <input type="hidden" name="action" value="add">

    <label>Select User</label>

    <select name="userId" required>
        <option value="">Choose User</option>

        <%
        List<Map<String,Object>> users =
            (List<Map<String,Object>>) request.getAttribute("users");

        if (users != null) {
            for (Map<String,Object> user : users) {
        %>

        <option value="<%= user.get("id") %>">
            <%= user.get("name") %> -
            <%= user.get("email") %>
        </option>

        <%
            }
        }
        %>
    </select>

    <label>Expense Title</label>
    <input type="text" name="title" required>

    <label>Amount</label>
    <input type="number" name="amount"
           min="0.01" step="0.01" required>

    <label>Category</label>
    <select name="category" required>
        <option value="">Select Category</option>
        <option>Food</option>
        <option>Travel</option>
        <option>Shopping</option>
        <option>Education</option>
        <option>Bills</option>
        <option>Health</option>
        <option>Other</option>
    </select>

    <label>Expense Date</label>
    <input type="date" name="expenseDate" required>

    <label>Description</label>
    <textarea name="description" rows="3"></textarea>

    <button type="submit">Add Expense</button>

</form>

</div>

<div class="container">

<h2>All User Expenses</h2>

<table>

<tr>
    <th>ID</th>
    <th>User</th>
    <th>Title</th>
    <th>Amount</th>
    <th>Category</th>
    <th>Date</th>
    <th>Actions</th>
</tr>

<%
List<Map<String,Object>> expenses =
    (List<Map<String,Object>>) request.getAttribute("expenses");

if (expenses != null && !expenses.isEmpty()) {

    for (Map<String,Object> expense : expenses) {
%>

<tr>

    <td><%= expense.get("id") %></td>
    <td><%= expense.get("name") %></td>
    <td><%= expense.get("title") %></td>
    <td>₹ <%= expense.get("amount") %></td>
    <td><%= expense.get("category") %></td>
    <td><%= expense.get("expense_date") %></td>

    <td>

        <a class="edit"
           href="<%= request.getContextPath() %>/admin-expenses?action=edit&id=<%= expense.get("id") %>">
           Edit
        </a>

        <form method="post"
              action="<%= request.getContextPath() %>/admin-expenses"
              style="display:inline"
              onsubmit="return confirm('Delete this expense?');">

            <input type="hidden" name="action" value="delete">

            <input type="hidden"
                   name="id"
                   value="<%= expense.get("id") %>">

            <button class="delete" type="submit">
                Delete
            </button>

        </form>

    </td>

</tr>

<%
    }
} else {
%>

<tr>
    <td colspan="7">No expenses found.</td>
</tr>

<%
}
%>

</table>

</div>

</body>
</html>

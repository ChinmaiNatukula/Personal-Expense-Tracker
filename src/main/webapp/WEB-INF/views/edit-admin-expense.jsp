
<%@ page import="java.util.Map" %>
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%
Map<String,Object> expense =
    (Map<String,Object>) request.getAttribute("expense");

if (expense == null) {
    response.sendRedirect(request.getContextPath() + "/admin-expenses");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Expense</title>

<style>
body {
    font-family: Arial;
    background: #f4f6fb;
}

.form-box {
    background: white;
    width: 450px;
    max-width: 95%;
    margin: 50px auto;
    padding: 30px;
    border-radius: 12px;
}

input, textarea {
    width: 100%;
    padding: 11px;
    margin: 10px 0 18px;
}

button {
    background: #5145cd;
    color: white;
    padding: 12px 20px;
    border: none;
}
</style>
</head>

<body>

<div class="form-box">

<h2>Edit Expense</h2>

<form method="post"
      action="<%= request.getContextPath() %>/admin-expenses">

    <input type="hidden" name="action" value="update">

    <input type="hidden"
           name="id"
           value="<%= expense.get("id") %>">

    <label>Expense Title</label>
    <input type="text"
           name="title"
           value="<%= expense.get("title") %>"
           required>

    <label>Amount</label>
    <input type="number"
           name="amount"
           step="0.01"
           min="0.01"
           value="<%= expense.get("amount") %>"
           required>

    <label>Category</label>
    <input type="text"
           name="category"
           value="<%= expense.get("category") %>"
           required>

    <label>Date</label>
    <input type="date"
           name="expenseDate"
           value="<%= expense.get("expense_date") %>"
           required>

    <label>Description</label>
    <textarea name="description"><%= expense.get("description") == null ? "" : expense.get("description") %></textarea>

    <button type="submit">Update Expense</button>

</form>

<br>

<a href="<%= request.getContextPath() %>/admin-expenses">
    Cancel
</a>

</div>

</body>
</html>

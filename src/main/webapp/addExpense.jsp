
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="com.expensetracker.model.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Expense</title>
</head>
<body>

<h2>Add New Expense</h2>

<form action="ExpenseServlet" method="post">

    <label>Expense Title</label>
    <input type="text" name="title" required>
    <br><br>

    <label>Amount</label>
    <input type="number" name="amount"
           step="0.01" min="0.01" required>
    <br><br>

    <label>Category</label>
    <select name="category" required>
        <option value="">Select Category</option>
        <option value="Food">Food</option>
        <option value="Travel">Travel</option>
        <option value="Shopping">Shopping</option>
        <option value="Education">Education</option>
        <option value="Health">Health</option>
        <option value="Other">Other</option>
    </select>
    <br><br>

    <label>Expense Date</label>
    <input type="date" name="expenseDate" required>
    <br><br>

    <label>Description</label>
    <textarea name="description"></textarea>
    <br><br>

    <button type="submit">Save Expense</button>

</form>

</body>
</html>

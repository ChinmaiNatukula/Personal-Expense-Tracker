
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: #f4f6fb;
    color: #222;
}

.header {
    background: #171d35;
    color: white;
    padding: 22px 35px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.header h2 {
    margin: 0;
}

.logout {
    background: #e74c3c;
    color: white;
    padding: 10px 18px;
    text-decoration: none;
    border-radius: 6px;
}

.container {
    padding: 35px;
}

.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
    gap: 20px;
}

.card {
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 3px 12px rgba(0,0,0,.08);
}

.card h3 {
    color: #666;
}

.card h1 {
    color: #5145cd;
}

.menu {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 20px;
    margin-top: 35px;
}

.menu a {
    background: white;
    padding: 25px;
    text-decoration: none;
    color: #222;
    border-radius: 12px;
    box-shadow: 0 3px 12px rgba(0,0,0,.08);
    font-size: 18px;
    font-weight: bold;
}

.menu a:hover {
    background: #5145cd;
    color: white;
}
</style>
</head>

<body>

<div class="header">
    <h2>Expense Tracker - Admin Panel</h2>

    <a class="logout"
       href="<%= request.getContextPath() %>/admin-logout">
       Logout
    </a>
</div>

<div class="container">

    <h2>Welcome, Admin!</h2>
    <p>Manage users and expenses from this dashboard.</p>

    <div class="cards">

        <div class="card">
            <h3>Total Users</h3>
            <h1>${totalUsers}</h1>
        </div>

        <div class="card">
            <h3>Total Expenses</h3>
            <h1>${totalExpenses}</h1>
        </div>

        <div class="card">
            <h3>Total Amount</h3>
            <h1>₹ ${totalAmount}</h1>
        </div>

    </div>

    <div class="menu">

        <a href="<%= request.getContextPath() %>/admin-users">
            👥 User Management
            <p>View, edit and delete users.</p>
        </a>

        <a href="<%= request.getContextPath() %>/admin-expenses">
            💰 Expense Management
            <p>Add, view, edit and delete expenses.</p>
        </a>

    </div>

</div>

</body>
</html>

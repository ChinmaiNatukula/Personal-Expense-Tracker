
<%@ page import="java.util.List" %>
<%@ page import="com.expensetracker.model.User" %>
<%@ page import="com.expensetracker.model.Expense" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    String context = request.getContextPath();

    List<Expense> expenses =
        (List<Expense>) request.getAttribute("expenses");

    Double total = (Double) request.getAttribute("total");
    if (total == null) {
        total = 0.0;
    }

    Double monthly = (Double) request.getAttribute("monthly");
    if (monthly == null) {
        monthly = 0.0;
    }

    int expenseCount = (expenses == null) ? 0 : expenses.size();
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Expense Tracker - Dashboard</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f4f6f9;
            display: flex;
        }

        .sidebar {
            width: 240px;
            height: 100vh;
            background: #172554;
            color: white;
            padding: 25px 15px;
            position: fixed;
            left: 0;
            top: 0;
        }

        .sidebar h2 {
            text-align: center;
            margin-bottom: 35px;
            font-size: 22px;
        }

        .sidebar a {
            display: block;
            color: white;
            text-decoration: none;
            padding: 14px;
            margin: 10px 0;
            border-radius: 6px;
            transition: 0.3s;
        }

        .sidebar a:hover {
            background: #2563eb;
        }

        .main {
            margin-left: 240px;
            width: calc(100% - 240px);
            padding: 30px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            flex-wrap: wrap;
            gap: 12px;
        }

        .topbar h1 {
            color: #172554;
        }

        .welcome {
            color: #555;
            font-size: 15px;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.07);
        }

        .card h3 {
            color: #666;
            font-size: 15px;
            margin-bottom: 15px;
        }

        .card h2 {
            color: #2563eb;
            font-size: 27px;
        }

        .section {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.07);
        }

        .section h2 {
            margin-bottom: 20px;
            color: #172554;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 13px;
            text-align: left;
            border-bottom: 1px solid #eee;
        }

        th {
            background: #eff6ff;
            color: #172554;
        }

        .empty {
            text-align: center;
            padding: 25px;
            color: #777;
        }

        .btn {
            display: inline-block;
            background: #2563eb;
            color: white;
            text-decoration: none;
            padding: 10px 16px;
            border-radius: 6px;
            margin-bottom: 18px;
        }

        .btn:hover {
            background: #1d4ed8;
        }

        @media(max-width: 700px) {
            .sidebar {
                width: 170px;
            }

            .main {
                margin-left: 170px;
                width: calc(100% - 170px);
                padding: 15px;
            }

            table {
                font-size: 12px;
            }

            th, td {
                padding: 8px;
            }
        }
    </style>
</head>

<body>

    <!-- Sidebar -->
    <div class="sidebar">
        <h2>Expense Tracker</h2>

        <a href="<%= context %>/dashboard">Dashboard</a>

        <a href="<%= context %>/expense?action=add">
            Add Expense
        </a>

        <a href="<%= context %>/expense?action=list">
            My Expenses
        </a>

        <a href="<%= context %>/logout">
            Logout
        </a>
    </div>

    <!-- Main Content -->
    <div class="main">

        <div class="topbar">
            <div>
                <h1>Dashboard</h1>
                <p class="welcome">
                    Welcome, <%= user.getName() %>!
                </p>
            </div>

            <a class="btn" href="<%= context %>/expense?action=add">
                + Add Expense
            </a>
        </div>

        <!-- Summary Cards -->
        <div class="cards">

            <div class="card">
                <h3>Total Expenses</h3>
                <h2>₹ <%= String.format("%.2f", total) %></h2>
            </div>

            <div class="card">
                <h3>This Month</h3>
                <h2>₹ <%= String.format("%.2f", monthly) %></h2>
            </div>

            <div class="card">
                <h3>Number of Expenses</h3>
                <h2><%= expenseCount %></h2>
            </div>

        </div>

        <!-- Recent Expenses -->
        <div class="section">

            <h2>Recent Expenses</h2>

            <a class="btn" href="<%= context %>/expense?action=list">
                View All Expenses
            </a>

            <% if (expenses == null || expenses.isEmpty()) { %>

                <div class="empty">
                    <p>No expenses found.</p>
                    <p>Click Add Expense to record your first expense.</p>
                </div>

            <% } else { %>

                <table>
                    <thead>
                        <tr>
                            <th>Title</th>
                            <th>Category</th>
                            <th>Amount</th>
                            <th>Date</th>
                        </tr>
                    </thead>

                    <tbody>
                        <% 
                            int count = 0;

                            for (Expense expense : expenses) {
                                if (count >= 5) {
                                    break;
                                }
                                count++;
                        %>

                        <tr>
                            <td><%= expense.getTitle() %></td>
                            <td><%= expense.getCategory() %></td>
                            <td>₹ <%= expense.getAmount() %></td>
                            <td><%= expense.getExpenseDate() %></td>
                        </tr>

                        <% } %>
                    </tbody>
                </table>

            <% } %>

        </div>

    </div>

</body>
</html>

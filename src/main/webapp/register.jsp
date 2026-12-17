
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Create Account | Expense Tracker</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body class="auth-body">

<div class="auth-container">

    <div class="auth-left">
        <h1>Expense Tracker</h1>
        <h2>Take Control of Your Money!</h2>
        <p>Track your expenses, manage your budget
           and build better financial habits.</p>
    </div>

    <div class="auth-card">

        <h2>Create Account</h2>
        <p class="subtitle">Register to start tracking expenses.</p>

        <% if(request.getAttribute("error") != null) { %>
            <p class="error">
                <%= request.getAttribute("error") %>
            </p>
        <% } %>

        <form action="register" method="post">

            <label>Full Name</label>
            <input type="text" name="name"
                   placeholder="Enter your name" required>

            <label>Email Address</label>
            <input type="email" name="email"
                   placeholder="Enter your email" required>

            <label>Password</label>
            <input type="password" name="password"
                   placeholder="Create password"
                   minlength="8" required>

            <label>Confirm Password</label>
            <input type="password" name="confirmPassword"
                   placeholder="Confirm password"
                   minlength="8" required>

            <button type="submit">Create Account</button>

        </form>

        <p class="auth-link">
            Already have an account?
            <a href="login.jsp">Login</a>
        </p>

    </div>
</div>

</body>
</html>

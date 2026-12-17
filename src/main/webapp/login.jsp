
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Expense Tracker Login</title>

<style>
* {
    box-sizing: border-box;
}

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background: linear-gradient(135deg, #0f172a, #1e40af);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
}

.login-box {
    background: white;
    width: 390px;
    padding: 35px;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.3);
}

h2 {
    text-align: center;
    color: #172554;
}

.subtitle {
    text-align: center;
    color: #64748b;
    margin-bottom: 25px;
}

.tabs {
    display: flex;
    margin-bottom: 25px;
    gap: 8px;
}

.tabs button {
    width: 50%;
    padding: 12px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
    background: #e2e8f0;
    font-weight: bold;
}

.tabs button.active {
    background: #1e40af;
    color: white;
}

label {
    display: block;
    margin-bottom: 8px;
    font-weight: bold;
}

input {
    width: 100%;
    padding: 12px;
    margin-bottom: 18px;
    border: 1px solid #cbd5e1;
    border-radius: 6px;
}

.login-btn {
    width: 100%;
    padding: 13px;
    background: #1e40af;
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    cursor: pointer;
}

.login-btn:hover {
    background: #172554;
}

.error {
    color: red;
    text-align: center;
    margin-bottom: 15px;
}

.register {
    text-align: center;
    margin-top: 20px;
}

.register a {
    color: #1e40af;
    text-decoration: none;
}

</style>

<script>
function selectLogin(type) {

    document.getElementById("loginType").value = type;

    document.getElementById("userTab").classList.remove("active");
    document.getElementById("adminTab").classList.remove("active");

    if (type === "user") {
        document.getElementById("userTab").classList.add("active");
        document.getElementById("loginForm").action =
            "<%=request.getContextPath()%>/login";
        document.getElementById("loginButton").innerText = "Login as User";
        document.getElementById("registerLink").style.display = "block";
    } else {
        document.getElementById("adminTab").classList.add("active");
        document.getElementById("loginForm").action =
            "<%=request.getContextPath()%>/admin-login";
        document.getElementById("loginButton").innerText = "Login as Admin";
        document.getElementById("registerLink").style.display = "none";
    }
}
</script>

</head>

<body>

<div class="login-box">

    <h2>Expense Tracker</h2>

    <p class="subtitle">Login to your account</p>

    <div class="tabs">

        <button type="button" id="userTab"
            class="active" onclick="selectLogin('user')">
            User Login
        </button>

        <button type="button" id="adminTab"
            onclick="selectLogin('admin')">
            Admin Login
        </button>

    </div>

    <%
        String error = (String) request.getAttribute("error");

        if (error != null) {
    %>
        <p class="error"><%= error %></p>
    <%
        }
    %>

    <form id="loginForm"
          action="<%=request.getContextPath()%>/login"
          method="post">

        <input type="hidden" id="loginType" value="user">

        <label>Email</label>
        <input type="email" name="email"
               placeholder="Enter your email" required>

        <label>Password</label>
        <input type="password" name="password"
               placeholder="Enter your password" required>

        <button type="submit" class="login-btn" id="loginButton">
            Login as User
        </button>

    </form>

    <div class="register" id="registerLink">
        Don't have an account?
        <a href="<%=request.getContextPath()%>/register.jsp">
            Register
        </a>
    </div>

</div>

</body>
</html>

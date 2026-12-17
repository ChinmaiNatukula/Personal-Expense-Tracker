
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    if (session.getAttribute("admin") != null) {
        response.sendRedirect(
            request.getContextPath() + "/admin-dashboard"
        );
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<style>
body {
    font-family: Arial;
    background: linear-gradient(135deg, #141e30, #243b55);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
}

.login-box {
    background: white;
    padding: 35px;
    width: 350px;
    border-radius: 12px;
}

h2 {
    text-align: center;
}

input {
    width: 100%;
    padding: 12px;
    margin: 10px 0;
    box-sizing: border-box;
}

button {
    width: 100%;
    padding: 12px;
    background: #243b55;
    color: white;
    border: none;
    cursor: pointer;
}

.error {
    color: red;
    text-align: center;
}

</style>
</head>

<body>

<div class="login-box">

    <h2>Admin Login</h2>

    <form action="<%= request.getContextPath() %>/admin-login"
          method="post">

        <input type="email"
               name="email"
               placeholder="Admin Email"
               required>

        <input type="password"
               name="password"
               placeholder="Admin Password"
               required>

        <button type="submit">Admin Login</button>

    </form>

    <%
        String error = (String) request.getAttribute("error");

        if (error != null) {
    %>
        <p class="error"><%= error %></p>
    <%
        }
    %>

    <a href="<%= request.getContextPath() %>/login.jsp">
        Back to User Login
    </a>

</div>

</body>
</html>

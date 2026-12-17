
<%@ page import="java.util.Map" %>

<%
    Map<String, Object> user =
        (Map<String, Object>) request.getAttribute("user");

    if (user == null) {
        response.sendRedirect(
            request.getContextPath() + "/admin-users"
        );
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit User</title>

<style>
body {
    font-family: Arial;
    background: #f4f6f9;
}

.container {
    width: 400px;
    margin: 60px auto;
    background: white;
    padding: 30px;
    border-radius: 10px;
}

input {
    width: 100%;
    padding: 12px;
    margin: 10px 0 18px;
    box-sizing: border-box;
}

button {
    background: #0d6efd;
    color: white;
    padding: 12px;
    width: 100%;
    border: none;
    cursor: pointer;
}

a {
    display: block;
    text-align: center;
    margin-top: 15px;
}
</style>

</head>

<body>

<div class="container">

    <h2>Edit User</h2>

    <form method="post"
          action="${pageContext.request.contextPath}/admin-users">

        <input type="hidden" name="action" value="update">

        <input type="hidden"
               name="id"
               value="<%=user.get("id")%>">

        <label>Full Name</label>

        <input type="text"
               name="name"
               value="<%=user.get("name")%>"
               required>

        <label>Email</label>

        <input type="email"
               name="email"
               value="<%=user.get("email")%>"
               required>

        <button type="submit">Update User</button>

    </form>

    <a href="${pageContext.request.contextPath}/admin-users">
        Cancel
    </a>

</div>

</body>
</html>

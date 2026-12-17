
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%
    if (session.getAttribute("admin") == null) {
        response.sendRedirect(
            request.getContextPath() + "/login.jsp"
        );
        return;
    }

    List<Map<String, Object>> users =
        (List<Map<String, Object>>) request.getAttribute("users");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Management</title>

<style>
body {
    font-family: Arial;
    background: #f4f6f9;
    margin: 0;
    padding: 30px;
}

.container {
    background: white;
    padding: 25px;
    border-radius: 10px;
    max-width: 1100px;
    margin: auto;
}

h2 {
    color: #263238;
}

button, .btn {
    padding: 9px 15px;
    border: none;
    border-radius: 5px;
    color: white;
    cursor: pointer;
    text-decoration: none;
}

.add {
    background: #198754;
}

.edit {
    background: #0d6efd;
}

.delete {
    background: #dc3545;
}

table {
    width: 100%;
    border-collapse: collapse;
    margin-top: 25px;
}

th, td {
    border: 1px solid #ddd;
    padding: 12px;
    text-align: center;
}

th {
    background: #263b5e;
    color: white;
}

tr:nth-child(even) {
    background: #f5f5f5;
}

form {
    display: inline;
}
</style>

</head>

<body>

<div class="container">

    <h2>User Management</h2>

    <a class="btn add"
       href="<%=request.getContextPath()%>/admin-users?action=add">
       + Add New User
    </a>

    <a class="btn edit"
       href="<%=request.getContextPath()%>/admin-dashboard">
       Back to Dashboard
    </a>

    <%
        String message = request.getParameter("message");

        if ("added".equals(message)) {
    %>
        <p style="color:green;">User added successfully!</p>
    <%
        } else if ("updated".equals(message)) {
    %>
        <p style="color:green;">User updated successfully!</p>
    <%
        } else if ("deleted".equals(message)) {
    %>
        <p style="color:green;">User deleted successfully!</p>
    <%
        }
    %>

    <table>

        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Actions</th>
        </tr>

        <%
            if (users != null && !users.isEmpty()) {

                for (Map<String, Object> user : users) {
        %>

        <tr>

            <td><%=user.get("id")%></td>

            <td><%=user.get("name")%></td>

            <td><%=user.get("email")%></td>

            <td>

                <a class="btn edit"
                   href="<%=request.getContextPath()%>/admin-users?action=edit&id=<%=user.get("id")%>">
                   Edit
                </a>

                <form method="post"
                      action="<%=request.getContextPath()%>/admin-users"
                      onsubmit="return confirm('Are you sure you want to delete this user and their expenses?');">

                    <input type="hidden"
                           name="action"
                           value="delete">

                    <input type="hidden"
                           name="id"
                           value="<%=user.get("id")%>">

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
            <td colspan="4">No users found.</td>
        </tr>

        <%
            }
        %>

    </table>

</div>

</body>
</html>

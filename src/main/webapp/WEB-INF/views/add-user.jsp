
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add User</title>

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
    background: #198754;
    color: white;
    padding: 12px;
    width: 100%;
    border: none;
    cursor: pointer;
}

a {
    display: block;
    margin-top: 15px;
    text-align: center;
}
</style>

</head>

<body>

<div class="container">

    <h2>Add New User</h2>

    <form method="post"
          action="${pageContext.request.contextPath}/admin-users">

        <input type="hidden" name="action" value="add">

        <label>Full Name</label>
        <input type="text"
               name="name"
               placeholder="Enter full name"
               required>

        <label>Email</label>
        <input type="email"
               name="email"
               placeholder="Enter email"
               required>

        <label>Password</label>
        <input type="password"
               name="password"
               placeholder="Enter password"
               required>

        <button type="submit">Save User</button>

    </form>

    <a href="${pageContext.request.contextPath}/admin-users">
        Back to User Management
    </a>

</div>

</body>
</html>

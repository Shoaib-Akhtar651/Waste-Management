<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Admin Login</title>
</head>
<body>

<h2>Admin Login</h2>

<form action="adminLogin" method="post">
    Username: <input type="text" name="username" required><br><br>
    Password: <input type="password" name="password" required><br><br>
    <input type="submit" value="Login">
</form>

<%
    String msg = request.getParameter("msg");
    if ("success".equals(msg)) {
%>
    <p style="color:green;">Admin Login Successful</p>
<%
    } else if ("error".equals(msg)) {
%>
    <p style="color:red;">Invalid Username or Password</p>
<%
    }
%>

</body>
</html>

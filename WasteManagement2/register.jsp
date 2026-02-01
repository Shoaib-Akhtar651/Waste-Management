<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>User Registration</title>
</head>
<body>

<h2>User Registration</h2>

<form action="register" method="post">
    Name: <input type="text" name="name" required><br><br>
    Email: <input type="email" name="email" required><br><br>
    Password: <input type="password" name="password" required><br><br>
    <input type="submit" value="Register">
</form>

<%
    String msg = request.getParameter("msg");
    if ("success".equals(msg)) {
%>
    <p style="color:green;">Registration Successful</p>
<%
    } else if ("error".equals(msg)) {
%>
    <p style="color:red;">Registration Failed</p>
<%
    }
%>

</body>
</html>

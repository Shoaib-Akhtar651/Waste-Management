<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>User Login</title>
</head>
<body>

<h2>User Login</h2>

<form action="login" method="post">
    Email: <input type="email" name="email" required><br><br>
    Password: <input type="password" name="password" required><br><br>
    <input type="submit" value="Login">
</form>

<%
    String msg = request.getParameter("msg");
    if ("invalid".equals(msg)) {
%>
    <p style="color:red;">Invalid Email or Password</p>
<%
    } else if ("error".equals(msg)) {
%>
    <p style="color:red;">Error occurred. Please try again.</p>
<%
    } else if ("success".equals(msg)) {
%>
    <p style="color:green;">Registration Successful! Please login.</p>
<%
    }
%>

</body>
</html>

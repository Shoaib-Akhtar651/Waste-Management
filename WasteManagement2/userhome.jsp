<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>User Home</title>
</head>
<body>

<%
    // session JSP ka implicit object hai
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String email = (String) session.getAttribute("user");
%>

<h2>Welcome, <%= email %>!</h2>

<p>This is your dashboard.</p>

<p><a href="complaint.jsp">Submit Complaint</a></p>
<p><a href="status.jsp">View Status</a></p>
<p><a href="LogoutServlet">Logout</a></p>

</body>
</html>

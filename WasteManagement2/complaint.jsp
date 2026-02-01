<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Submit Complaint</title>
</head>
<body>

<%
    if(session == null || session.getAttribute("user") == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>

<h2>Submit Complaint</h2>

<form action="ComplaintServlet" method="post">
    <textarea name="complaint" rows="5" cols="40" required></textarea><br><br>
    <input type="submit" value="Submit Complaint">
</form>

<%
    String msg = request.getParameter("msg");
    if("success".equals(msg)){
%>
    <p style="color:green;">Complaint submitted successfully</p>
<%
    }
%>

<p><a href="userhome.jsp">Back to Home</a></p>

</body>
</html>

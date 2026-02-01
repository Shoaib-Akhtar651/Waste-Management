<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.project.util.DBConnection" %>

<html>
<head>
    <title>Complaint Status</title>
</head>
<body>

<%
    if (session == null || session.getAttribute("user") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String email = (String) session.getAttribute("user");
%>

<h2>Your Complaint Status</h2>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Complaint</th>
        <th>Status</th>
        <th>Date</th>
    </tr>

<%
    try {
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(
            "SELECT id, complaint_text, status, created_at FROM complaints WHERE user_email=?"
        );
        ps.setString(1, email);

        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
%>
    <tr>
        <td><%= rs.getInt("id") %></td>
        <td><%= rs.getString("complaint_text") %></td>
        <td><%= rs.getString("status") %></td>
        <td><%= rs.getDate("created_at") %></td>
    </tr>
<%
        }
        rs.close();
        ps.close();
        con.close();
    } catch (Exception e) {
        out.println("Error loading status");
        e.printStackTrace();
    }
%>

</table>

<p><a href="userhome.jsp">Back to Home</a></p>

</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>Admin Home</title>
    <link rel="stylesheet" href="css/styles.css">
</head>
<body class="form-page">

    <div class="form-container adminLogin">
        <h2>Welcome, Admin!</h2>
        <p>You are successfully logged in.</p>

        <!-- PROPER LOGOUT -->
        <form action="${pageContext.request.contextPath}/LogoutServlet" method="get">
            <button type="submit">Logout</button>
        </form>
    </div>

</body>
</html>

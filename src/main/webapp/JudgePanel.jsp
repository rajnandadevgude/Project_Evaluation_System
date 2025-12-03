<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // If judge not logged in → redirect
    if(session.getAttribute("judgeName") == null){
        response.sendRedirect("Login.jsp");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Judge Panel</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            background: #f0f0f0;
        }

        .navbar {
            background: #4CAF50;
            padding: 12px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: white;
        }

        .navbar h2 {
            margin: 0;
        }

        .btn {
            background: white;
            color: #4CAF50;
            padding: 8px 15px;
            border-radius: 5px;
            text-decoration: none;
            font-weight: bold;
        }

        .btn:hover {
            background: #e7e7e7;
        }

        .container {
            padding: 20px;
        }

    </style>
</head>

<body>

    <div class="navbar">
        <h2>Judge Panel</h2>

        <div>
            <a href="judgeDashboard.jsp" class="btn">⬅ Back</a>
            <a href="LogoutServlet" class="btn">Logout</a>
        </div>
    </div>

    <div class="container">
        <h3>Welcome, <%= session.getAttribute("judgeName") %> 👋</h3>

        <p>Here you can check projects and give marks.</p>
    </div>

</body>
</html>

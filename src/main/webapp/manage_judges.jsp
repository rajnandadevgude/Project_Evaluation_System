<%@ page import="java.sql.*, java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Judges</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    body {
        background: #eef2f3;
        font-family: 'Poppins', sans-serif;
    }
    .container-box {
        margin-top: 40px;
        background: white;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0px 6px 18px rgba(0,0,0,0.1);
    }
    h2 {
        font-weight: 600;
    }
</style>

</head>
<body>


<!-- Include Sidebar -->
<%@ include file="sidebar.jsp" %>


<div class="container col-lg-8 container-box">

    <h2 class="mb-4 text-center">Manage Judges</h2>

    <a href="add_judge.jsp" class="btn btn-primary mb-3">Add New Judge</a>

    <table class="table table-bordered table-hover">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
                <th>Action</th>
            </tr>
        </thead>

        <tbody>
        <%
            Connection con = null;
            PreparedStatement ps = null;
            ResultSet rs = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project_evalution","root","root");

                ps = con.prepareStatement("SELECT * FROM users WHERE role='judge'");
                rs = ps.executeQuery();

                while(rs.next()) {
        %>
            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("fname") %> <%= rs.getString("lname") %></td>
                <td><%= rs.getString("email") %></td>

                <td>
                    <a href="DeleteJudgeServlet?id=<%= rs.getInt("id") %>" 
                       class="btn btn-danger btn-sm"
                       onclick="return confirm('Are you sure you want to delete this judge?');">
                       Delete
                    </a>
                </td>
            </tr>

        <%      }
            } catch(Exception e) {
                out.println("Error: "+ e.getMessage());
            }
        %>
        </tbody>
    </table>

</div>

</body>
</html>

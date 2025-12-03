<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Project Scoreboard</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #eef2f7;
            min-height: 100vh;
            padding-left: 240px; /* sidebar space */
        }

        .main-content {
            padding: 40px 50px;
        }

        .page-title {
            text-align: center;
            color: #2a3f5f;
            font-size: 34px;
            font-weight: 700;
            margin-bottom: 25px;
            letter-spacing: 0.5px;
        }

        .card-box {
            background: #ffffff;
            padding: 25px;
            border-radius: 18px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.08);
            border: none;
            margin-top: 20px;
        }

        .btn-back {
            background: #3f6ff5;
            color: #fff;
            font-weight: 600;
            border-radius: 8px;
            padding: 6px 14px;
            transition: 0.3s ease;
        }
        .btn-back:hover {
            background: #2f5be0;
            color: #fff;
        }

        table {
            border-radius: 14px;
            overflow: hidden;
        }

        thead tr {
            background: #2a3f5f !important;
            color: #fff;
            font-size: 15px;
        }

        tbody tr {
            background: #ffffff;
            transition: 0.3s;
        }

        tbody tr:hover {
            background: #f1f5ff;
            transform: scale(1.01);
        }

    </style>
</head>
<body>

    <%@ include file="sidebar.jsp" %>

    <div class="main-content">

        <h2 class="page-title">📊 Project Scoreboard</h2>

        <div class="text-end mb-3">
            <a href="admin_dashboard.jsp" class="btn btn-back btn-sm">⬅ Back to Dashboard</a>
        </div>

        <div class="card-box">

            <table class="table table-bordered table-hover text-center">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Project Name</th>
                        <th>Team Name</th>
                        <th>Innovation</th>
                        <th>Technical</th>
                        <th>Presentation</th>
                        <th>Teamwork</th>
                        <th>Total Marks</th>
                    </tr>
                </thead>

                <tbody>
                    <%
                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            try (Connection con = DriverManager.getConnection(
                                    "jdbc:mysql://localhost:3306/project_evalution", "root", "root")) {

                                String sql = "SELECT p.id, p.project_name, p.team_name, "
                                           + "e.innovation, e.technical_feasibility, e.presentation, e.teamwork, e.total_marks "
                                           + "FROM projects p "
                                           + "LEFT JOIN evaluations e ON p.id = e.project_id "
                                           + "ORDER BY e.total_marks DESC";

                                try (PreparedStatement ps = con.prepareStatement(sql);
                                     ResultSet rs = ps.executeQuery()) {

                                    boolean hasData = false;

                                    while (rs.next()) {
                                        hasData = true;
                    %>
                    <tr>
                        <td><%= rs.getInt("id") %></td>
                        <td><%= rs.getString("project_name") %></td>
                        <td><%= rs.getString("team_name") %></td>
                        <td><%= rs.getInt("innovation") %></td>
                        <td><%= rs.getInt("technical_feasibility") %></td>
                        <td><%= rs.getInt("presentation") %></td>
                        <td><%= rs.getInt("teamwork") %></td>
                        <td><%= rs.getInt("total_marks") %></td>
                    </tr>
                    <%
                                    }

                                    if (!hasData) {
                    %>
                    <tr>
                        <td colspan="8" class="text-warning fw-bold">No projects or evaluations found.</td>
                    </tr>
                    <%
                                    }
                                }
                            }
                        } catch(Exception e) {
                            out.println("<tr><td colspan='8' class='text-danger'>Error: " + e.getMessage() + "</td></tr>");
                        }
                    %>
                </tbody>

            </table>

        </div>

    </div>

</body>
</html>

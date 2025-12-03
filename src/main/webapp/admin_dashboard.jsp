<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    int judgeCount = 4, projectCount = 3, pendingCount = 2;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/project_evalution", "root", "root"
        );

        PreparedStatement ps1 = con.prepareStatement("SELECT COUNT(*) FROM user");
        ResultSet rs1 = ps1.executeQuery();
        if(rs1.next()) judgeCount = rs1.getInt(1);

        PreparedStatement ps2 = con.prepareStatement("SELECT COUNT(*) FROM projects");
        ResultSet rs2 = ps2.executeQuery();
        if(rs2.next()) projectCount = rs2.getInt(1);

        PreparedStatement ps3 = con.prepareStatement("SELECT COUNT(*) FROM projects WHERE status='pending'");
        ResultSet rs3 = ps3.executeQuery();
        if(rs3.next()) pendingCount = rs3.getInt(1);

        con.close();

    } catch(Exception e) { e.printStackTrace(); }
%>

<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>

<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

<style>

    body {
        background: #f4f7fc;
        font-family: "Poppins", sans-serif;
        padding-left: 230px;
    }

    .dashboard-wrapper {
        margin-top: 50px;
        padding: 10px 40px;
    }

    /* 🔹 Project Name Title */
    .project-title {
        font-size: 34px;
        font-weight: 700;
        color: #333;
        text-align: center;
        margin-bottom: 40px;
    }

    /* Normal Cards (no glass) */
    .stat-card {
        background: #ffffff;
        border: 1px solid #ddd;
        border-radius: 14px;
        padding: 30px 20px;
        text-align: center;
        transition: 0.3s ease;
        box-shadow: 0 4px 12px rgba(0,0,0,0.07);
    }

    .stat-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 6px 18px rgba(0,0,0,0.1);
    }

    .stat-icon i {
        font-size: 42px;
        color: #4c6ef5;
        margin-bottom: 12px;
    }

    .stat-card h3 {
        font-size: 22px;
        font-weight: 600;
        margin-bottom: 5px;
    }

    .stat-card p {
        font-size: 16px;
        margin: 0;
        color: #555;
    }

</style>

</head>
<body>

<%@ include file="sidebar.jsp" %>

<div class="dashboard-wrapper">

    <!-- 🔹 YOUR PROJECT NAME ADDED HERE -->
    <h2 class="project-title">Project Evaluation System</h2>

    <div class="row g-4">

        <!-- Judges -->
        <div class="col-md-4">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fa-solid fa-user-tie"></i>
                </div>
                <h3>Total Judges</h3>
                <p><%= judgeCount %> Registered</p>
            </div>
        </div>

        <!-- Projects -->
        <div class="col-md-4">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fa-solid fa-diagram-project"></i>
                </div>
                <h3>Total Projects</h3>
                <p><%= projectCount %> Submitted</p>
            </div>
        </div>

        <!-- Pending -->
        <div class="col-md-4">
            <div class="stat-card">
                <div class="stat-icon">
                    <i class="fa-solid fa-hourglass-half"></i>
                </div>
                <h3>Pending Reviews</h3>
                <p><%= pendingCount %> Remaining</p>
            </div>
        </div>

    </div>

</div>

</body>
</html>

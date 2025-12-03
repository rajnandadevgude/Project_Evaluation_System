<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.*, com.project.Project" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Projects</title>

    <!-- BOOTSTRAP -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- FONTAWESOME -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <!-- GOOGLE FONT -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #8EC5FC, #E0C3FC);
            min-height: 100vh;
            overflow-x: hidden;
        }

        /* Sidebar spacing */
        .main-content {
            margin-left: 260px; /* matches sidebar width */
            padding: 40px 30px;
        }

        h2 {
            font-weight: 700;
            margin-bottom: 30px;
            color: #333;
        }

        /* Glass card / container */
        .glass-card {
            background: rgba(255,255,255,0.25);
            backdrop-filter: blur(12px);
            border-radius: 18px;
            padding: 30px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
            transition: .3s;
        }

        .glass-card:hover {
            transform: translateY(-4px);
        }

        /* Project Cards for quick stats (like dashboard) */
        .card-box {
            background: rgba(255,255,255,0.25);
            padding: 25px;
            border-radius: 18px;
            backdrop-filter: blur(12px);
            box-shadow: 0px 8px 25px rgba(0,0,0,0.15);
            text-align: center;
            transition: .3s;
            cursor: pointer;
        }

        .card-box:hover {
            transform: translateY(-6px);
        }

        .card-box i {
            font-size: 32px;
            color: #6e8efb;
            margin-bottom: 10px;
        }

        /* Action Buttons like cards */
        .action-buttons {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
            margin-bottom: 30px;
        }

        .action-buttons a {
            flex: 1 1 150px;
            text-decoration: none;
            color: #333;
            background: rgba(255,255,255,0.25);
            padding: 20px;
            border-radius: 15px;
            font-weight: 500;
            text-align: center;
            transition: 0.3s;
        }

        .action-buttons a:hover {
            background: #6e8efb;
            color: #fff;
            transform: translateY(-4px);
        }

        /* Table */
        .table-responsive {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        thead {
            background: rgba(0,0,0,0.15);
            color: #333;
        }

        tbody tr {
            background: rgba(255,255,255,0.15);
            transition: 0.3s ease;
        }

        tbody tr:hover {
            background: rgba(110,142,251,0.2);
            transform: scale(1.01);
        }

        td, th {
            padding: 12px;
            text-align: center;
        }

        @media(max-width: 768px) {
            .main-content {
                margin-left: 0;
                padding: 20px;
            }
            .action-buttons {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>

<!-- Include Sidebar -->
<%@ include file="sidebar.jsp" %>

<div class="main-content">
    <h2>📁 Manage Projects</h2>

    <!-- Action buttons like dashboard cards -->
    <div class="action-buttons">
        <a href="add_project.jsp"><i class="fa fa-plus-circle"></i><br>Add Project</a>
        <a href="ListProjectsServlet"><i class="fa fa-sync-alt"></i><br>Refresh</a>
       
    </div>

    <!-- Projects Table -->
    <div class="table-responsive glass-card">
        <table class="table table-borderless" border="1">
            <thead >
                <tr>
                    <th>ID</th>
                    <th>Project Name</th>
                    <th>Team Name</th>
                    <th>Members</th>
                    <th>Description</th>
                     <th>Actions</th>
                </tr>
            </thead>
           <tbody>
<%
    List<Project> projects = (List<Project>) request.getAttribute("projectList");
    if (projects != null && !projects.isEmpty()) {
        for (Project p : projects) {
%>
    <tr>
        <td><%= p.getId() %></td>
        <td><%= p.getProject_name() %></td>
        <td><%= p.getTeam_name() %></td>

        <td>
            <%= p.getMember1() %><br>
            <%= p.getMember2() %><br>
            <%= p.getMember3() %><br>
            <%= p.getMember4() %>
        </td>

        <td><%= p.getDescription() %></td>

        <!-- ACTION BUTTONS -->
        <td>
            <a href="edit_project.jsp?id=<%= p.getId() %>"
               class="btn btn-warning btn-sm px-3"
               style="border-radius: 10px;">
                <i class="fa fa-edit"></i> Edit
            </a>

            <a href="DeleteProjectServlet?id=<%= p.getId() %>"
               class="btn btn-danger btn-sm px-3"
               style="border-radius: 10px;"
               onclick="return confirm('Are you sure you want to delete this project?')">
                <i class="fa fa-trash"></i> Delete
            </a>
        </td>
    </tr>

<%
        }
    } else {
%>
    <tr>
        <td colspan="6" class="text-center fw-bold">No Projects Found</td>
    </tr>
<%
    }
%>
</tbody>

        </table>
    </div>
</div>

</body>
</html>

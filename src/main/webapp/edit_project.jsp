<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    int id = Integer.parseInt(request.getParameter("id"));

    Class.forName("com.mysql.jdbc.Driver");
    Connection con = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/project_evalution", "root", "root");

    PreparedStatement ps = con.prepareStatement("SELECT * FROM projects WHERE id=?");
    ps.setInt(1, id);

    ResultSet rs = ps.executeQuery();
    rs.next();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Project</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #a8edea, #fed6e3);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px;
        }

        .card-glass {
            background: rgba(255, 255, 255, 0.25);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border-radius: 20px;
            padding: 35px;
            width: 650px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }

        h2 {
            font-weight: 600;
            text-align: center;
            margin-bottom: 25px;
            color: #333;
        }

        label {
            font-weight: 500;
            margin-top: 12px;
        }

        .btn-primary {
            width: 100%;
            padding: 12px;
            font-size: 16px;
            border-radius: 12px;
            background: #4a90e2;
            border: none;
        }

        .btn-primary:hover {
            background: #357ab8;
        }

        /* Back Button Style */
        .btn-back {
            background: #ff6b6b;
            color: white;
            border-radius: 12px;
            padding: 10px 22px;
            text-decoration: none;
            font-weight: 500;
            display: inline-block;
            margin-bottom: 20px;
        }

        .btn-back:hover {
            background: #e63946;
            color: white;
        }
    </style>
</head>

<body>

<div class="card-glass">

    <!-- Back Button -->
<a href="javascript:history.back()" class="btn-back">⬅ Back</a>

    <h2>✏️ Edit Project Details</h2>

    <form action="EditProjectServlet" method="post">

        <input type="hidden" name="id" value="<%= rs.getInt("id") %>">

        <label>Project Name</label>
        <input class="form-control" type="text" name="project_name"
               value="<%= rs.getString("project_name") %>" required>

        <label>Team Name</label>
        <input class="form-control" type="text" name="team_name"
               value="<%= rs.getString("team_name") %>" required>

        <label>Member 1</label>
        <input class="form-control" type="text" name="member1"
               value="<%= rs.getString("member1") %>">

        <label>Member 2</label>
        <input class="form-control" type="text" name="member2"
               value="<%= rs.getString("member2") %>">

        <label>Member 3</label>
        <input class="form-control" type="text" name="member3"
               value="<%= rs.getString("member3") %>">

        <label>Member 4</label>
        <input class="form-control" type="text" name="member4"
               value="<%= rs.getString("member4") %>">

        <label>Description</label>
        <textarea class="form-control" name="description" rows="4"><%= rs.getString("description") %></textarea>

        <button class="btn btn-primary mt-4">Update Project</button>
    </form>
</div>

</body>
</html>

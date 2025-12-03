<%@ page import="java.sql.*" %>
<%@ page import="java.util.*, com.project.Project" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    List<Map<String,Object>> rows = new ArrayList<>();
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/project_evalution","root","root");
             PreparedStatement ps = con.prepareStatement(
                "SELECT p.id, p.project_name, p.team_name, e.total_marks " +
                "FROM projects p LEFT JOIN evaluations e ON p.id = e.project_id ORDER BY p.id DESC")) {

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Map<String,Object> m = new HashMap<>();
                    m.put("id", rs.getInt("id"));
                    m.put("project_name", rs.getString("project_name"));
                    m.put("team_name", rs.getString("team_name"));
                    m.put("total_marks", rs.getObject("total_marks")); // may be null
                    rows.add(m);
                }
            }
        }
    } catch (Exception ex) {
        ex.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Evaluations</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body>
<div class="container mt-4">
    <h2>Evaluations</h2>
    <table class="table table-bordered">
        <thead class="table-dark">
            <tr><th>ID</th><th>Project</th><th>Team</th><th>Total Marks</th><th>Action</th></tr>
        </thead>
        <tbody>
        <%
            if (!rows.isEmpty()) {
                for (Map<String,Object> r : rows) {
        %>
            <tr>
                <td><%= r.get("id") %></td>
                <td><%= r.get("project_name") %></td>
                <td><%= r.get("team_name") %></td>
                <td><%= r.get("total_marks") != null ? r.get("total_marks") : "Not evaluated" %></td>
                <td><a class="btn btn-primary" href="evaluate_project.jsp?projectId=<%= r.get("id") %>">Evaluate</a></td>
            </tr>
        <%
                }
            } else {
        %>
            <tr><td colspan="5" class="text-center">No evaluations found</td></tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>
</body>
</html>

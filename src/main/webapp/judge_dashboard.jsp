<%@ page import="java.util.*, com.project.Project" %>
<!DOCTYPE html>
<html>
<head>
<title>Judge Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    background: linear-gradient(135deg,#89f7fe,#66a6ff);
    font-family: 'Poppins';
    margin: 0;
    padding: 0;
    display: flex;
}

/* Sidebar */
.sidebar {
    width: 230px;
    height: 100vh;
    background: rgba(0,0,0,0.6);
    color: white;
    padding-top: 30px;
    position: fixed;
    left: 0;
    top: 0;
    backdrop-filter: blur(10px);
}

.sidebar h2 {
    text-align: center;
    font-weight: bold;
    margin-bottom: 30px;
}

.sidebar a {
    display: block;
    padding: 12px 25px;
    margin: 8px 0;
    text-decoration: none;
    color: white;
    font-size: 16px;
    border-radius: 8px;
}

.sidebar a:hover {
    background: rgba(255,255,255,0.2);
}

.sidebar .active {
    background: rgba(255,255,255,0.3);
}

.content {
    margin-left: 250px;
    width: calc(100% - 250px);
    padding: 40px;
}

.box {
    background: rgba(255,255,255,0.2);
    backdrop-filter: blur(10px);
    padding: 25px;
    border-radius: 16px;
}

.btn-eval { font-weight:600; }
.btn-eval:hover { opacity:0.9; }
.btn-evaluated {
    background: #6c757d;
    color:white;
    font-weight:600;
    pointer-events:none;
}
</style>

</head>

<body>

<!-- ⭐ VERTICAL SIDEBAR -->
<div class="sidebar">
    <h2>Judge Panel</h2>

    <a class="active" href="JudgeDashboardServlet">Dashboard</a>
    <a href="JudgeDashboardServlet">Back</a>
    <a href="LogoutServlet">Logout</a>
</div>

<!-- ⭐ MAIN CONTENT -->
<div class="content">
    <div class="box">
        <h2 class="text-center fw-bold mb-4">Judge Dashboard</h2>

        <table class="table table-hover">
            <tr class="table-dark">
                <th>ID</th>
                <th>Project Name</th>
                <th>Team Name</th>
                <th>Description</th>
                <th>Total Marks</th>
                <th>Action</th>
            </tr>

        <%
        List<Project> projects = (List<Project>) request.getAttribute("projectList");
        if(projects != null && !projects.isEmpty()) {
            for(Project p : projects){
        %>
            <tr>
                <td><%= p.getId() %></td>
                <td><%= p.getProject_name() %></td>
                <td><%= p.getTeam_name() %></td>
                <td><%= p.getDescription() %></td>
                <td><%= p.isEvaluated() ? p.getTotalMarks() : "-" %></td>
                <td>
                    <% if(p.isEvaluated()) { %>
                        <button class="btn btn-evaluated btn-sm">Evaluated</button>
                    <% } else { %>
                        <a class="btn btn-eval btn-sm btn-success"
                           href="evaluate_project.jsp?project_id=<%=p.getId()%>">Evaluate</a>
                    <% } %>
                </td>
            </tr>
        <%
            }
        } else {
        %>
            <tr>
                <td colspan="6" class="text-center text-danger fw-bold">No Projects Found</td>
            </tr>
        <% } %>

        </table>

    </div>
</div>

</body>
</html>

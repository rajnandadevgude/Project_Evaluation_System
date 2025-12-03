<%@ page import="java.util.*, com.project.EvaluatedProject" %>
<!DOCTYPE html>
<html>
<head>
<title>Evaluated Projects</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    background: #e3f2fd;
    font-family: 'Poppins';
}
.card-box{
    background: white;
    padding: 20px;
    margin-top: 30px;
    border-radius: 12px;
    box-shadow: 0 0 12px rgba(0,0,0,0.1);
}
</style>
</head>
<body>

<div class="container card-box">

<h2 class="text-center fw-bold mb-4">Evaluated Projects</h2>

<table class="table table-bordered table-striped table-hover">
    <thead class="table-dark">
        <tr>
            <th>ID</th>
            <th>Project Name</th>
            <th>Team</th>
            <th>Total Marks</th>
            <th>Details</th>
        </tr>
    </thead>

    <tbody>
        <%
            List<EvaluatedProject> list = (List<EvaluatedProject>) request.getAttribute("evaluatedList");

            if(list != null && !list.isEmpty()){
                for(EvaluatedProject ep : list){
        %>
        <tr>
            <td><%= ep.getId() %></td>
            <td><%= ep.getProjectName() %></td>
            <td><%= ep.getTeamName() %></td>
            <td><strong><%= ep.getTotalMarks() %></strong></td>
            <td>
                <a href="view_evaluation.jsp?id=<%= ep.getId() %>" class="btn btn-info btn-sm">View</a>
            </td>
        </tr>
        <%  } } else { %>
        <tr>
            <td colspan="5" class="text-center text-danger fw-bold">
                No Evaluated Projects Found
            </td>
        </tr>
        <% } %>
    </tbody>
</table>

</div>

</body>
</html>

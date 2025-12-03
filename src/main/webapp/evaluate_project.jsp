<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Evaluate Project</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body { 
    background: linear-gradient(135deg,#f6d365,#fda085);
    font-family:'Poppins';
    margin: 0;
    padding: 0;
    display: flex;
}

/* Sidebar (SAME AS DASHBOARD) */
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

/* Main Content */
.content {
    margin-left: 250px;
    width: calc(100% - 250px);
    padding: 40px;
}

.box { 
    background: rgba(255,255,255,0.2); 
    backdrop-filter: blur(12px); 
    padding:25px; 
    border-radius:16px; 
}
</style>

<script>
function validateForm() {
    const fields = ['innovation','technical','presentation','teamwork'];
    for(let f of fields) {
        const val = document.forms["evalForm"][f].value;
        if(val === "" || val === null) {
            alert(f.charAt(0).toUpperCase() + f.slice(1) + " is required");
            return false;
        }
        if(isNaN(val) || val < 0 || val > 10) {
            alert(f.charAt(0).toUpperCase() + f.slice(1) + " must be a number between 0 and 10");
            return false;
        }
    }
    return true;
}
</script>

</head>
<body>

<!-- ⭐ VERTICAL SIDEBAR -->
<div class="sidebar">
    <h2>Judge Panel</h2>

    <a href="JudgeDashboardServlet">📊 Dashboard</a>
    <a href="javascript:history.back()">⬅ Back</a>
    <a href="LogoutServlet">🚪 Logout</a>
</div>

<!-- ⭐ MAIN CONTENT -->
<div class="content">

<div class="container box">
<h2 class="text-center fw-bold mb-4">Evaluate Project</h2>

<%
String id = request.getParameter("project_id");
if(id == null || id.isEmpty()){
    out.println("<p class='text-danger'>ERROR: Project ID is missing.</p>");
} else {
%>

<form name="evalForm" action="EvaluateProjectServlet" method="post" onsubmit="return validateForm()">
    <input type="hidden" name="project_id" value="<%= id %>">

    <label>Innovation (0-10)</label>
    <input type="number" name="innovation" class="form-control" min="0" max="10" required>

    <label class="mt-2">Technical Depth (0-10)</label>
    <input type="number" name="technical" class="form-control" min="0" max="10" required>

    <label class="mt-2">Presentation (0-10)</label>
    <input type="number" name="presentation" class="form-control" min="0" max="10" required>

    <label class="mt-2">Teamwork (0-10)</label>
    <input type="number" name="teamwork" class="form-control" min="0" max="10" required>

    <label class="mt-2">Remarks</label>
    <textarea name="remarks" class="form-control"></textarea>

    <button class="btn btn-success mt-3 w-100 fw-bold" type="submit">Submit Evaluation</button>
</form>

<% } %>

</div>
</div>

</body>
</html>

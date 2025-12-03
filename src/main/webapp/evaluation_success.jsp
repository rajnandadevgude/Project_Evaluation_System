<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Evaluation Submitted</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #141E30, #243B55);
            font-family: 'Poppins', sans-serif;
            color: white;
        }
        .card {
            margin-top: 80px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(15px);
            border-radius: 18px;
            padding: 30px;
            box-shadow: 0px 8px 20px rgba(0,0,0,0.4);
        }
        h2 { font-weight: 700; }
    </style>
</head>
<body>

<div class="container">
    <div class="card text-center">
        <h2>✔ Evaluation Submitted Successfully!</h2>
        <p class="mt-3 fs-4">Total Score: <strong><%= request.getAttribute("totalScore") %></strong></p>

        <a href="JudgeDashboardServlet" class="btn btn-light mt-3">Go Back to Dashboard</a>
    </div>
</div>

</body>
</html>

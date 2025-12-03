<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Project</title>

    <!-- BOOTSTRAP -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- GOOGLE FONTS -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- FONTAWESOME -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            min-height: 100vh;
            margin: 0;
            background: linear-gradient(135deg, #8EC5FC, #E0C3FC);
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .glass-card {
            background: rgba(255,255,255,0.2);
            backdrop-filter: blur(15px);
            border-radius: 20px;
            padding: 40px;
            max-width: 500px;
            width: 100%;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            border: 1px solid rgba(255,255,255,0.3);
            transition: transform 0.3s ease;
        }

        .glass-card:hover {
            transform: translateY(-5px);
        }

        h4 {
            text-align: center;
            font-weight: 600;
            margin-bottom: 25px;
            color: #333;
            text-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }

        .form-control {
            border-radius: 12px;
            padding: 12px 15px;
            margin-bottom: 15px;
            border: none;
            background: rgba(255,255,255,0.3);
            color: #333;
            font-weight: 500;
            transition: 0.3s;
        }

        .form-control:focus {
            background: rgba(255,255,255,0.45);
            box-shadow: 0 0 10px rgba(110,142,251,0.4);
            outline: none;
        }

        textarea.form-control {
            resize: none;
            height: 100px;
        }

        .btn-submit {
            width: 100%;
            padding: 12px;
            border-radius: 12px;
            background: #6e8efb;
            color: #fff;
            font-weight: 600;
            border: none;
            transition: 0.3s;
        }

        .btn-submit:hover {
            background: #556cd6;
            transform: translateY(-3px);
        }

        @media(max-width: 576px) {
            .glass-card {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>

<div class="glass-card">
    <h4><i class="fa fa-folder-plus"></i> Add New Project</h4>
    <form action="AddProjectServlet" method="post">
        <input type="text" name="project_name" class="form-control" placeholder="Project Name" required>
        <input type="text" name="team_name" class="form-control" placeholder="Team Name" required>
        <input type="text" name="member1" class="form-control" placeholder="Member 1">
        <input type="text" name="member2" class="form-control" placeholder="Member 2">
        <input type="text" name="member3" class="form-control" placeholder="Member 3">
        <input type="text" name="member4" class="form-control" placeholder="Member 4">
        <textarea name="description" class="form-control" placeholder="Project Description"></textarea>
        <button type="submit" class="btn-submit mt-2">Submit</button>
    </form>
</div>

</body>
</html>

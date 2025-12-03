<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<!-- Bootstrap CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #89f7fe, #66a6ff);
        min-height: 100vh;
    }

    .bg-image-section {
        background-image: url("https://mdbootstrap.com/img/new/textures/full/171.jpg");
        height: 260px;
        background-size: cover;
        background-position: center;
        filter: brightness(0.75);
    }

    .glass-card {
        margin-top: -120px;
        background: rgba(255, 255, 255, 0.25);
        border-radius: 18px;
        padding: 40px;
        backdrop-filter: blur(12px);
        box-shadow: 0px 10px 28px rgba(0, 0, 0, 0.20);
        border: 1px solid rgba(255, 255, 255, 0.3);
    }

    h2 {
        font-weight: 700;
        letter-spacing: 1px;
    }

    .form-control, .form-select {
        border-radius: 12px;
        padding: 12px;
        border: 1px solid #ccc;
        transition: .3s;
    }

    .form-control:focus, .form-select:focus {
        border-color: #5a4ff0;
        box-shadow: 0 0 0 2px rgba(90, 79, 240, 0.3);
    }

    .btn-login {
        margin-top: 15px;
        padding: 12px;
        border-radius: 12px;
        background: linear-gradient(135deg, #6e8efb, #a777e3);
        box-shadow: 0px 4px 12px rgba(0,0,0,0.15);
        font-weight: 600;
        border: none;
        transition: .3s;
    }

    .btn-login:hover {
        transform: scale(1.05);
    }

    .signup-link {
        color: #fff;
        font-weight: 500;
        text-decoration: none;
        transition: .3s;
    }

    .signup-link:hover {
        color: #ffe082;
    }
</style>

<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>

</head>
<body>

<!-- Background section -->
<div class="bg-image-section w-100"></div>

<div class="container">
    <div class="col-lg-5 col-md-7 mx-auto glass-card">

        <h2 class="text-center mb-4">Welcome Back</h2>

        <form action="LoginServlet" method="post">

            <!-- Role Selection Dropdown -->
            <div class="mb-3">
                <select class="form-select" name="role" required>
                    <option value="">Select Role</option>
                    <option value="admin">Admin</option>
                    <option value="judge">Judge</option>
                </select>
            </div>

            <div class="mb-3">
                <input type="email" class="form-control" placeholder="Email Address" name="email" required>
            </div>

            <div class="mb-3">
                <input type="password" class="form-control" placeholder="Password" name="password" required>
            </div>

            <button type="submit" class="btn-login w-100">Login</button>

            <div class="text-center mt-4">
                <p class="text-white">Don't have an account?
                    <a href="signup.jsp" class="signup-link">Sign Up</a>
                </p>
            </div>

        </form>
    </div>
</div>

</body>
</html>

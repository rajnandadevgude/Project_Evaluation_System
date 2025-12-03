<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign Up</title>

<!-- Bootstrap CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Google Fonts -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #8EC5FC 0%, #E0C3FC 100%);
        min-height: 100vh;
    }

    .bg-image-section {
        background-image: url('https://mdbootstrap.com/img/new/textures/full/171.jpg');
        height: 260px;
        background-size: cover;
        background-position: center;
        filter: brightness(0.7);
    }

    .glass-card {
        margin-top: -120px;
        background: rgba(255, 255, 255, 0.25);
        backdrop-filter: blur(12px);
        border-radius: 18px;
        padding: 40px;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
        border: 1px solid rgba(255, 255, 255, 0.3);
    }

    h2 {
        font-weight: 700;
        letter-spacing: 1px;
    }

    .form-control {
        border-radius: 12px;
        padding: 12px;
        border: 1px solid #ddd;
        transition: 0.3s ease;
    }

    .form-control:focus {
        border-color: #5a4ff0;
        box-shadow: 0 0 0 2px rgba(90, 79, 240, 0.3);
    }

    .btn-primary {
        border-radius: 12px;
        padding: 12px;
        background: linear-gradient(135deg, #6e8efb, #a777e3);
        font-weight: 600;
        border: none;
        transition: 0.3s ease;
    }

    .btn-primary:hover {
        transform: scale(1.04);
    }

    .social-btn i {
        font-size: 22px;
        color: #444;
        transition: 0.3s;
    }

    .social-btn:hover i {
        transform: scale(1.25);
        color: #6e8efb;
        
     .signup-link {
        color: #fff;
        font-weight: 500;
        text-decoration: none;
        transition: .3s;
    }
    }
</style>

<!-- Font Awesome -->
<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>

</head>
<body>

<!-- Background Section -->
<div class="bg-image-section w-100"></div>

<!-- Glassmorphism Card -->
<div class="container">
    <div class="col-lg-7 col-md-9 mx-auto glass-card">

        <h2 class="text-center mb-4">Create Your Account</h2>

        <form action="SignupServlet" method="post">

		 <!-- Role Selection Dropdown -->
            <div class="mb-3">
                <select class="form-select" name="role" required>
                    <option value="">Select Role</option>
                    <option value="admin">Admin</option>
                    <!--  <option value="judge">Judge</option>-->
                </select>
            </div>
            <div class="row">
                <div class="col-md-6 mb-3">
                    <input type="text" class="form-control" placeholder="First Name" name="fname" required>
                </div>

                <div class="col-md-6 mb-3">
                    <input type="text" class="form-control" placeholder="Last Name" name="lname" required>
                </div>
            </div>

            <div class="mb-3">
                <input type="email" class="form-control" placeholder="Email Address" name="email" required>
            </div>

            <div class="mb-3">
                <input type="password" class="form-control" placeholder="Password" name="password" required>
            </div>

            

            <!-- Submit -->
            <button type="submit" class="btn btn-primary w-100 mb-4">Sign Up</button>

            <div class="text-center mt-4">
                <p class="text-white">Don't have an account?
                    <a href="login.jsp" class="signup-link">Login</a>
                </p>
            </div>

        </form>
    </div>
</div>

</body>
</html>

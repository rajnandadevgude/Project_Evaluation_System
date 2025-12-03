<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

<style>
/* Sidebar Container */
.sidebar {
    width: 240px;                  /* fixed width */
    height: 100vh;                 /* full viewport height */
    position: fixed;               /* stay fixed on the left */
    top: 0;
    left: 0;
    background: rgba(255, 255, 255, 0.25);  /* translucent background */
    backdrop-filter: blur(10px);   /* glass effect */
    padding: 20px;
    box-shadow: 0 0 20px rgba(0,0,0,0.15);
    display: flex;
    flex-direction: column;
    z-index: 1000;
}

/* Sidebar Heading */
.sidebar h3 {
    font-weight: 700;
    font-size: 1.5rem;
    margin-bottom: 30px;
    text-align: center;
    color: #333;
}

/* Sidebar Links */
.sidebar a {
    display: flex;
    align-items: center;
    gap: 10px;
    padding: 12px;
    margin-bottom: 10px;
    border-radius: 10px;
    font-weight: 500;
    text-decoration: none;
    color: #333;
    transition: all 0.3s ease;
    font-size: 1rem;
}

/* Sidebar Links Hover Effect */
.sidebar a:hover {
    background: #6e8efb;  /* nice gradient color */
    color: #fff;
    transform: scale(1.03);
}

/* Icon inside links */
.sidebar a i {
    font-size: 1.2rem;
}

/* Optional: Active link */
.sidebar a.active {
    background: #556cd6;
    color: white;
}
</style>

<div class="sidebar">
    <h3>Admin Panel</h3>

    <a href="manage_judges.jsp"><i class="fa fa-users"></i> Manage Judges</a>
    <a href="ListProjectsServlet"><i class="fa fa-folder"></i> Manage Projects</a>
    <a href="view_scoreboard.jsp"><i class="fa fa-chart-line"></i> View Scoreboard</a>
    <a href="#"><i class="fa fa-user"></i> Profile</a>
    <a href="login.jsp"><i class="fa fa-sign-out-alt"></i> Logout</a>
</div>

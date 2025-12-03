package com.project;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // Database details
    private final String jdbcURL = "jdbc:mysql://localhost:3306/project_evalution";
    private final String jdbcUsername = "root";
    private final String jdbcPassword = "root";  // change if required

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String role = request.getParameter("role");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            // Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword)) {

                String query = "SELECT * FROM users WHERE email=? AND password=? AND role=?";
                PreparedStatement ps = con.prepareStatement(query);
                ps.setString(1, email);
                ps.setString(2, password);
                ps.setString(3, role);

                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    // User found, create session
                    HttpSession session = request.getSession();
                    session.setAttribute("email", email);
                    session.setAttribute("role", role);

                    // Redirect based on role
                    if ("admin".equalsIgnoreCase(role)) {
                        response.sendRedirect("admin_dashboard.jsp"); // Admin JSP
                    } else if ("judge".equalsIgnoreCase(role)) {
                        response.sendRedirect("JudgeDashboardServlet"); // Judge servlet
                    } else {
                        response.getWriter().println("<h3 style='color:red; text-align:center;'>Unknown role!</h3>");
                    }

                } else {
                    // Invalid login
                    response.getWriter().println("<h3 style='color:red; text-align:center;'>Invalid Email / Password / Role</h3>");
                    request.getRequestDispatcher("login.jsp").include(request, response);
                }

            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;'>Database Error: " + e.getMessage() + "</h3>");
        }
    }

    // Optional: handle GET request by redirecting to login page
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }
}

package com.project;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/EvaluateProjectServlet")
public class EvaluateProjectServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final String DB_URL = "jdbc:mysql://localhost:3306/project_evalution";
    private final String DB_USER = "root";
    private final String DB_PASSWORD = "root";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int projectId = Integer.parseInt(request.getParameter("project_id"));
            int innovation = Integer.parseInt(request.getParameter("innovation"));
            int technical = Integer.parseInt(request.getParameter("technical"));
            int presentation = Integer.parseInt(request.getParameter("presentation"));
            int teamwork = Integer.parseInt(request.getParameter("teamwork"));
            String remarks = request.getParameter("remarks");

            // Load JDBC driver
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD)) {

                // Insert into evaluations, missing columns set to 0
                String sql = "INSERT INTO evaluations " +
                        "(project_id, problem_identification, innovation, technical_feasibility, " +
                        "product_design, sustainability_impact, market_viability, presentation, teamwork, remarks) " +
                        "VALUES (?, 0, ?, ?, 0, 0, 0, ?, ?, ?)";

                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, projectId);     // project_id
                ps.setInt(2, innovation);    // innovation
                ps.setInt(3, technical);     // technical_feasibility
                ps.setInt(4, presentation);  // presentation
                ps.setInt(5, teamwork);      // teamwork
                ps.setString(6, remarks);    // remarks

                ps.executeUpdate();
                ps.close();

                // Redirect to dashboard after submission
                response.sendRedirect("JudgeDashboardServlet");

            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h3 style='color:red;'>ERROR: " + e.getMessage() + "</h3>");
        }
    }
}

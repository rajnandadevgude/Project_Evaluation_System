package com.project;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/SubmitEvaluationServlet")
public class SubmitEvaluationServlet extends HttpServlet {

    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/project_evaluation",
                "root",
                "root"
        );
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int projectId = Integer.parseInt(request.getParameter("projectId"));

        int problem = Integer.parseInt(request.getParameter("problem_identification"));
        int innovation = Integer.parseInt(request.getParameter("innovation"));
        int technical = Integer.parseInt(request.getParameter("technical_feasibility"));
        int design = Integer.parseInt(request.getParameter("product_design"));
        int impact = Integer.parseInt(request.getParameter("sustainability_impact"));
        int market = Integer.parseInt(request.getParameter("market_viability"));
        int presentation = Integer.parseInt(request.getParameter("presentation"));
        int teamwork = Integer.parseInt(request.getParameter("teamwork"));

        try (Connection conn = getConnection()) {

            String sql = "INSERT INTO evaluations (project_id, problem_identification, innovation, " +
                    "technical_feasibility, product_design, sustainability_impact, market_viability, " +
                    "presentation, teamwork) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, projectId);
            ps.setInt(2, problem);
            ps.setInt(3, innovation);
            ps.setInt(4, technical);
            ps.setInt(5, design);
            ps.setInt(6, impact);
            ps.setInt(7, market);
            ps.setInt(8, presentation);
            ps.setInt(9, teamwork);

            ps.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("view_evaluations.jsp");
    }
}

package com.project;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ListEvaluatedProjectsServlet")
public class ListEvaluatedProjectsServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/project_evalution";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "root";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<EvaluatedProject> list = new ArrayList<>();

        String query =
            "SELECT p.id, p.project_name, p.team_name, " +
            "e.problem_identification, e.innovation, e.technical_feasibility, " +
            "e.product_design, e.sustainability_impact, e.market_viability, " +
            "e.presentation, e.teamwork, e.total_marks, e.remarks " +
            "FROM evaluations e INNER JOIN projects p ON p.id = e.project_id " +
            "ORDER BY e.total_marks DESC";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                EvaluatedProject ep = new EvaluatedProject();

                ep.setId(rs.getInt("id"));
                ep.setProjectName(rs.getString("project_name"));
                ep.setTeamName(rs.getString("team_name"));

                ep.setProblemIdentification(rs.getInt("problem_identification"));
                ep.setInnovation(rs.getInt("innovation"));
                ep.setTechnicalFeasibility(rs.getInt("technical_feasibility"));
                ep.setProductDesign(rs.getInt("product_design"));
                ep.setSustainabilityImpact(rs.getInt("sustainability_impact"));
                ep.setMarketViability(rs.getInt("market_viability"));
                ep.setPresentation(rs.getInt("presentation"));
                ep.setTeamwork(rs.getInt("teamwork"));

                ep.setTotalMarks(rs.getInt("total_marks"));
                ep.setRemarks(rs.getString("remarks"));

                list.add(ep);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception ex) {
            ex.printStackTrace();
            request.setAttribute("error", ex.getMessage());
        }

        request.setAttribute("evaluatedList", list);
        RequestDispatcher rd = request.getRequestDispatcher("evaluated_projects.jsp");
        rd.forward(request, response);
    }
}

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

@WebServlet("/ViewEvaluationsServlet")
public class ViewEvaluationsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private static final String DB_URL = "jdbc:mysql://localhost:3306/project_evalution";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "root";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Evaluation> evaluations = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            String sql = "SELECT * FROM evaluations";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Evaluation e = new Evaluation();
                e.setProjectId(rs.getInt("project_id"));
                e.setProblemIdentification(rs.getInt("problem_identification"));
                e.setInnovation(rs.getInt("innovation"));
                e.setTechnicalFeasibility(rs.getInt("technical_feasibility"));
                e.setProductDesign(rs.getInt("product_design"));
                e.setSustainabilityImpact(rs.getInt("sustainability_impact"));
                e.setMarketViability(rs.getInt("market_viability"));
                e.setPresentation(rs.getInt("presentation"));
                e.setTeamwork(rs.getInt("teamwork"));
                e.setTotalMarks(
                    e.getProblemIdentification() + e.getInnovation() + e.getTechnicalFeasibility() +
                    e.getProductDesign() + e.getSustainabilityImpact() + e.getMarketViability() +
                    e.getPresentation() + e.getTeamwork()
                );

                evaluations.add(e);
            }

            con.close();
        } catch (Exception ex) {
            ex.printStackTrace();
        }

        request.setAttribute("evaluations", evaluations);
        RequestDispatcher rd = request.getRequestDispatcher("view_evaluations.jsp");
        rd.forward(request, response);
    }
}

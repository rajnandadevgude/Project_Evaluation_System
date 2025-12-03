package com.project;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/JudgeDashboardServlet")
public class JudgeDashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Project> projects = new ArrayList<>();

        try(Connection con = Database.connect();
            PreparedStatement ps = con.prepareStatement(
                "SELECT p.*, e.id AS eval_id, " +
                "COALESCE(e.innovation,0) + COALESCE(e.technical_feasibility,0) + " +
                "COALESCE(e.presentation,0) + COALESCE(e.teamwork,0) AS total_marks " +
                "FROM projects p LEFT JOIN evaluations e ON p.id = e.project_id ORDER BY p.id DESC");
            ResultSet rs = ps.executeQuery()) {

            while(rs.next()) {
                Project p = new Project();
                p.setId(rs.getInt("id"));
                p.setProject_name(rs.getString("project_name"));
                p.setTeam_name(rs.getString("team_name"));
                p.setDescription(rs.getString("description"));

                int evalId = rs.getInt("eval_id");
                p.setEvaluated(evalId > 0);
                p.setTotalMarks(rs.getInt("total_marks"));

                projects.add(p);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("projectList", projects);
        request.getRequestDispatcher("judge_dashboard.jsp").forward(request, response);
    }
}

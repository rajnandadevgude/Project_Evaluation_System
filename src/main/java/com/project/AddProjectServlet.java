package com.project;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/AddProjectServlet")
public class AddProjectServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/project_evalution";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "root";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String pname = request.getParameter("project_name");
        String team = request.getParameter("team_name");
        String m1 = request.getParameter("member1");
        String m2 = request.getParameter("member2");
        String m3 = request.getParameter("member3");
        String m4 = request.getParameter("member4");
        String desc = request.getParameter("description");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
                 PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO projects(project_name, team_name, member1, member2, member3, member4, description) VALUES (?, ?, ?, ?, ?, ?, ?)"
                 )) {

                ps.setString(1, pname);
                ps.setString(2, team);
                ps.setString(3, m1);
                ps.setString(4, m2);
                ps.setString(5, m3);
                ps.setString(6, m4);
                ps.setString(7, desc);
                ps.executeUpdate();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("ListProjectsServlet");
    }
}

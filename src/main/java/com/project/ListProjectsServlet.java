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

@WebServlet("/ListProjectsServlet")
public class ListProjectsServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/project_evalution";
    private static final String DB_USER = "root";
    private static final String DB_PASSWORD = "root";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Project> list = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);
                 PreparedStatement ps = con.prepareStatement("SELECT * FROM projects ORDER BY id DESC");
                 ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    Project p = new Project();
                    p.setId(rs.getInt("id"));
                    p.setProject_name(rs.getString("project_name"));
                    p.setTeam_name(rs.getString("team_name"));
                    p.setMember1(rs.getString("member1"));
                    p.setMember2(rs.getString("member2"));
                    p.setMember3(rs.getString("member3"));
                    p.setMember4(rs.getString("member4"));
                    p.setDescription(rs.getString("description"));
                    list.add(p);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", e.getMessage());
        }

        request.setAttribute("projectList", list);
        RequestDispatcher rd = request.getRequestDispatcher("manage_projects.jsp");
        rd.forward(request, response);
    }
}

package com.project;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/EditProjectServlet")
public class EditProjectServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String projectName = request.getParameter("project_name");
        String teamName = request.getParameter("team_name");
        String m1 = request.getParameter("member1");
        String m2 = request.getParameter("member2");
        String m3 = request.getParameter("member3");
        String m4 = request.getParameter("member4");
        String desc = request.getParameter("description");

        try {
            Class.forName("com.mysql.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/project_evalution", "root", "root");

            PreparedStatement ps = con.prepareStatement(
                "UPDATE projects SET project_name=?, team_name=?, member1=?, member2=?, member3=?, member4=?, description=? WHERE id=?"
            );

            ps.setString(1, projectName);
            ps.setString(2, teamName);
            ps.setString(3, m1);
            ps.setString(4, m2);
            ps.setString(5, m3);
            ps.setString(6, m4);
            ps.setString(7, desc);
            ps.setInt(8, id);

            ps.executeUpdate();

            response.sendRedirect("ListProjectsServlet");
        }
        catch(Exception e) {
            e.printStackTrace();
        }
    }
}

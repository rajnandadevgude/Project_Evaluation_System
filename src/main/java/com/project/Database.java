package com.project;

import java.sql.Connection;
import java.sql.DriverManager;

public class Database {

    public static Connection connect() {
        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/project_evalution",   // your DB name
                    "root",                                   // your username
                    "root"                                        // your password
            );
        } 
        catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}

package com.db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static Connection con;

    public static Connection getConnection() {

        try {
            if (con == null || con.isClosed()) {

                Class.forName("com.mysql.jdbc.Driver"); // For MySQL 5

                con = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3309/hall_management",
                        "root",
                        "root"   // change password if needed
                );
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
        }

        return con;
    }
}
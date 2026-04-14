package com.admin;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/pendingHallServlet")
public class PendingHallServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<String[]> hallList = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "SELECT location, sitting_capacity FROM halls WHERE status='PENDING'"
            );

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String[] hall = new String[3];
                hall[0] = "Hall - " + rs.getString("location");
                hall[1] = rs.getString("location");
                hall[2] = String.valueOf(rs.getInt("sitting_capacity"));
                hallList.add(hall);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("pendingHalls", hallList);
        request.getRequestDispatcher("pending.jsp").forward(request, response);
    }
}
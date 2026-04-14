package com.owner;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ReportsServlet")
public class ReportsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<String[]> reviewsList = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

           String query = "SELECT user_name, rating, comment FROM reviews ORDER BY created_at DESC";
PreparedStatement ps = con.prepareStatement(query);

ResultSet rs = ps.executeQuery();

while (rs.next()) {
    String[] row = new String[3];
    row[0] = rs.getString("user_name");
    row[1] = rs.getString("rating");
    row[2] = rs.getString("comment"); // ✅ FIX HERE

    reviewsList.add(row);
}

            request.setAttribute("reviews", reviewsList);

        } catch (Exception e) {
            e.printStackTrace();
        }

        RequestDispatcher rd = request.getRequestDispatcher("reports.jsp");
        rd.forward(request, response);
    }
}
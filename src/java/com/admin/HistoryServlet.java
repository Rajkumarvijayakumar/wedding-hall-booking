package com.admin;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
@WebServlet("/HistoryServlet")
public class HistoryServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<String[]> historyList = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            String query = "SELECT b.user_name, h.location, b.booking_date, b.created_at, b.payment_status, " +
               "IFNULL(r.rating,0), IFNULL(r.comment,'No Review') " +
               "FROM bookings b " +
               "JOIN halls h ON b.hall_id = h.id " +
               "LEFT JOIN reviews r ON b.user_name = r.user_name";

            PreparedStatement ps = con.prepareStatement(query);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                String[] row = new String[7];

                row[0] = rs.getString(1);
                row[1] = rs.getString(2);
                row[2] = rs.getString(3);
                row[3] = rs.getString(4);
                row[4] = rs.getString(5);
                row[5] = rs.getString(6);
                row[6] = rs.getString(7);

                historyList.add(row);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        System.out.println("History Size: " + historyList.size()); // 🔥 debug

        request.setAttribute("historyData", historyList);
        request.getRequestDispatcher("history.jsp").forward(request, response);
    }
}
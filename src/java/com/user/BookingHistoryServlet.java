package com.user;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/BookingHistoryServlet")
public class BookingHistoryServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<String[]> bookings = new ArrayList<>();

        try {

            Connection con = DBConnection.getConnection();

            // ✅ JOIN QUERY
            String sql = "SELECT b.id, h.location, b.festival_name, b.booking_date, " +
                         "b.event_time, b.guest_count, b.status " +
                         "FROM bookings b " +
                         "JOIN halls h ON b.hall_id = h.id " +
                         "ORDER BY b.id DESC";

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                String[] b = new String[7];

                b[0] = rs.getString("id");           // Booking ID
                b[1] = rs.getString("location");     // ✅ Hall Location (cuddalore)
                b[2] = rs.getString("festival_name");
                b[3] = rs.getString("booking_date");
                b[4] = rs.getString("event_time");
                b[5] = rs.getString("guest_count");
                b[6] = rs.getString("status");

                bookings.add(b);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("bookings", bookings);
        request.getRequestDispatcher("booking-history.jsp").forward(request, response);
    }
}
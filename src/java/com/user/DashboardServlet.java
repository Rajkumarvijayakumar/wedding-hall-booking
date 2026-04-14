package com.user;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int active = 0;
        int past = 0;
        int guests = 0;

        try {
            Connection con = DBConnection.getConnection();

            int userId = (int) request.getSession().getAttribute("userId");

            System.out.println("USER ID = " + userId);

            // ✅ ACTIVE BOOKINGS
            String activeSql =
                "SELECT COUNT(*) FROM bookings " +
                "WHERE user_id=? AND payment_status IN ('NOT_PAID','PARTIAL')";

            PreparedStatement ps = con.prepareStatement(activeSql);
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                active = rs.getInt(1);
            }

            // ✅ PAST EVENTS
            String pastSql =
                "SELECT COUNT(*) FROM bookings " +
                "WHERE user_id=? AND payment_status='PAID'";

            ps = con.prepareStatement(pastSql);
            ps.setInt(1, userId);
            rs = ps.executeQuery();

            if (rs.next()) {
                past = rs.getInt(1);
            }

            // ✅ LAST EVENT GUEST
            String guestSql =
                "SELECT guest_count FROM bookings " +
                "WHERE user_id=? AND payment_status='PAID' " +
                "ORDER BY id DESC LIMIT 1";

            ps = con.prepareStatement(guestSql);
            ps.setInt(1, userId);
            rs = ps.executeQuery();

            if (rs.next()) {
                guests = rs.getInt("guest_count");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("active", active);
        request.setAttribute("past", past);
        request.setAttribute("guests", guests);

        request.getRequestDispatcher("user-dashboard.jsp").forward(request, response);
    }
}
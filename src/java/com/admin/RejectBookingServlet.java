package com.admin;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/RejectBookingServlet")
public class RejectBookingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ Session check (optional but safe)
        HttpSession session = request.getSession(false);
        if (session == null) {
            response.sendRedirect("admin-login.jsp");
            return;
        }

        String bookingId = request.getParameter("bookingId");

        System.out.println("Booking ID = " + bookingId);

        Connection con = null;
        PreparedStatement ps = null;

        try {

            con = DBConnection.getConnection();

            // ✅ FIXED QUERY (id instead of booking_id)
            String query = "UPDATE bookings SET status='REJECTED' WHERE id=?";
            ps = con.prepareStatement(query);

            ps.setString(1, bookingId.trim());

            int row = ps.executeUpdate();

            System.out.println("Rows Updated = " + row);

            // ✅ Redirect back to Owner page
            if (row > 0) {
                response.sendRedirect(request.getContextPath() + "/OwnerBookingServlet");
            } else {
                response.getWriter().println("❌ Reject Failed - ID not found");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        } finally {
            try {
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
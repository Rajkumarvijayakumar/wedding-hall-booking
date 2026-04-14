package com.user;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/PaymentPageServlet")
public class PaymentPageServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String userName = request.getParameter("userName");

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            con = DBConnection.getConnection();

            String sql = "SELECT * FROM bookings WHERE user_name=? AND status='APPROVED' ORDER BY id DESC LIMIT 1";

            ps = con.prepareStatement(sql);
            ps.setString(1, userName);

            rs = ps.executeQuery();

            if (rs.next()) {

                // ✅ EXISTING (unchanged)
                request.setAttribute("bookingId", rs.getInt("id"));
                request.setAttribute("total", rs.getDouble("total_amount"));

                // ✅ ADDED (NEW — only what you asked 🔥)
                request.setAttribute("function", rs.getString("festival_name"));
                request.setAttribute("advance", rs.getDouble("advance_amount"));
                request.setAttribute("balance", rs.getDouble("balance_amount"));

                request.getRequestDispatcher("payment.jsp").forward(request, response);

            } else {
                response.getWriter().println("Booking not found");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}
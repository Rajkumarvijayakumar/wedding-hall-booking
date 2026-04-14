package com.user;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/BalancePaymentServlet")
public class BalancePaymentServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        try {
            Connection con = DBConnection.getConnection();

            String sql = "SELECT * FROM bookings WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                request.setAttribute("bookingId", rs.getInt("id"));
                request.setAttribute("function", rs.getString("festival_name"));
                request.setAttribute("total", rs.getDouble("total_amount"));
                request.setAttribute("advance", rs.getDouble("advance_amount"));
                request.setAttribute("balance", rs.getDouble("balance_amount"));

                // ✅ FIXED LINE
                request.getRequestDispatcher("/payment-balance.jsp").forward(request, response);

            } else {
                response.getWriter().println("Booking not found");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String bookingId = request.getParameter("bookingId");

        try {

            Connection con = DBConnection.getConnection();

            String fetch = "SELECT total_amount FROM bookings WHERE id=?";
            PreparedStatement ps = con.prepareStatement(fetch);
            ps.setString(1, bookingId);

            ResultSet rs = ps.executeQuery();

            double total = 0;

            if (rs.next()) {
                total = rs.getDouble("total_amount");
            }

            String update = "UPDATE bookings SET advance_amount=?, balance_amount=0, payment_status='PAID' WHERE id=?";
            ps = con.prepareStatement(update);
            ps.setDouble(1, total);
            ps.setString(2, bookingId);

            ps.executeUpdate();

            response.sendRedirect("payment-success.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Payment Failed ❌");
        }
    }
}
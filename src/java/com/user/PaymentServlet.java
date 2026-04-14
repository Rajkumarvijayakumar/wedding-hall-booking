package com.user;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String bookingId = request.getParameter("bookingId");
        String amountStr = request.getParameter("amount");
        String type = request.getParameter("type");

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            con = DBConnection.getConnection();

            // ✅ fetch current values
            String fetch = "SELECT total_amount, advance_amount FROM bookings WHERE id=?";
            ps = con.prepareStatement(fetch);
            ps.setString(1, bookingId);
            rs = ps.executeQuery();

            double total = 0;
            double advance = 0;

            if (rs.next()) {
                total = rs.getDouble("total_amount");
                advance = rs.getDouble("advance_amount");
            }

            // ✅ amount parse
            double amount = 0;
            if (amountStr != null && !amountStr.isEmpty()) {
                amount = Double.parseDouble(amountStr);
            }

            double newAdvance = advance;
            double newBalance = total;

            // 🔥 PAYMENT LOGIC
            if ("ADVANCE".equals(type)) {

                newAdvance = advance + amount;

                // 🔥 safety (over payment avoid)
                if (newAdvance > total) {
                    newAdvance = total;
                }

                newBalance = total - newAdvance;

            } 
            else if ("FULL".equals(type)) {

                newAdvance = total;
                newBalance = 0;

            } 
            else {
                response.getWriter().println("Invalid payment type");
                return;
            }

            // ✅ payment status
            String paymentStatus = (newBalance == 0) ? "PAID" : "PARTIAL";

            // 🔥 DEBUG LOG (remove later)
            System.out.println("TOTAL: " + total);
            System.out.println("OLD ADVANCE: " + advance);
            System.out.println("PAID: " + amount);
            System.out.println("NEW ADVANCE: " + newAdvance);
            System.out.println("NEW BALANCE: " + newBalance);

            // ✅ update query
            String update = "UPDATE bookings SET advance_amount=?, balance_amount=?, payment_status=? WHERE id=?";
            ps = con.prepareStatement(update);
            ps.setDouble(1, newAdvance);
            ps.setDouble(2, newBalance);
            ps.setString(3, paymentStatus);
            ps.setString(4, bookingId);

            ps.executeUpdate();

            // ✅ redirect
            response.sendRedirect("payment-success.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Payment Error: " + e.getMessage());
        } finally {
            // ✅ close resources
            try {
                if (rs != null) rs.close();
                if (ps != null) ps.close();
                if (con != null) con.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}
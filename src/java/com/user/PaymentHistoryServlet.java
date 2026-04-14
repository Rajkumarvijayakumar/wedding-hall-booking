package com.user;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/PaymentHistoryServlet")
public class PaymentHistoryServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<String[]> payments = new ArrayList<>();

        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {

            con = DBConnection.getConnection();

            // ✅ id சேர்த்தது (IMPORTANT)
            String sql = "SELECT id, festival_name, total_amount, advance_amount, " +
                         "balance_amount, created_at FROM bookings ORDER BY id DESC";

            ps = con.prepareStatement(sql);
            rs = ps.executeQuery();

            while (rs.next()) {

                // ✅ array size 6
                String[] p = new String[6];

                // Function
                p[0] = rs.getString("festival_name");

                // Total
                p[1] = rs.getString("total_amount");

                // Advance
                p[2] = rs.getString("advance_amount");

                // Balance
                p[3] = rs.getString("balance_amount");

                // Date (only yyyy-MM-dd)
                Timestamp ts = rs.getTimestamp("created_at");
                String date = "";
                if (ts != null) {
                    date = new SimpleDateFormat("yyyy-MM-dd").format(ts);
                }
                p[4] = date;

                // ✅ Booking ID (MAIN FIX 🔥)
                p[5] = rs.getString("id");

                payments.add(p);
            }

            // ✅ debug
            System.out.println("✅ Payments fetched: " + payments.size());

        } catch (Exception e) {
            System.out.println("❌ ERROR in PaymentHistoryServlet");
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch(Exception e){}
            try { if (ps != null) ps.close(); } catch(Exception e){}
            try { if (con != null) con.close(); } catch(Exception e){}
        }

        // ✅ send to JSP
        request.setAttribute("payments", payments);

        RequestDispatcher rd = request.getRequestDispatcher("payment-history.jsp");
        rd.forward(request, response);
    }
}
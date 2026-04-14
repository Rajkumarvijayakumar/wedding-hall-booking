package com.owner;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/OwnerReportServlet")
public class OwnerReportServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ArrayList<String[]> list = new ArrayList<>();

        try {
            Connection con = DBConnection.getConnection();

            // ✅ TOTAL EVENTS (ALL APPROVED)
            PreparedStatement ps1 = con.prepareStatement(
                "SELECT COUNT(*) FROM bookings WHERE status='APPROVED'"
            );
            ResultSet rs1 = ps1.executeQuery();
            if (rs1.next()) {
                request.setAttribute("events", rs1.getInt(1));
            }

            // ✅ MONTHLY REVENUE
           PreparedStatement ps2 = con.prepareStatement(
"SELECT IFNULL(SUM(advance_amount),0) FROM bookings WHERE status='APPROVED' AND MONTH(booking_date)=MONTH(CURDATE())"
);
            ResultSet rs2 = ps2.executeQuery();
            if (rs2.next()) {
                request.setAttribute("revenue", rs2.getDouble(1));
            }

            // ✅ TOTAL BALANCE
            PreparedStatement ps3 = con.prepareStatement(
                "SELECT IFNULL(SUM(balance_amount),0) FROM bookings WHERE status='APPROVED'"
            );
            ResultSet rs3 = ps3.executeQuery();
            if (rs3.next()) {
                request.setAttribute("balance", rs3.getDouble(1));
            }

            // ✅ EVENT DETAILS WITH MOBILE (FIXED JOIN 🔥)
            PreparedStatement ps4 = con.prepareStatement(
                "SELECT b.user_name, u.phone, b.booking_date, b.total_amount, b.advance_amount, b.balance_amount " +
                "FROM bookings b LEFT JOIN users u ON b.user_name = u.full_name " +
                "WHERE b.status='APPROVED'"
            );

            ResultSet rs4 = ps4.executeQuery();

            while (rs4.next()) {
                String[] row = new String[6];

                row[0] = rs4.getString("user_name");      // Name
                row[1] = rs4.getString("phone");          // ✅ Mobile (FIXED)
                row[2] = rs4.getString("booking_date");   // Date
                row[3] = rs4.getString("total_amount");   // Total
                row[4] = rs4.getString("advance_amount"); // Advance
                row[5] = rs4.getString("balance_amount");// Balance

                list.add(row);
            }

            request.setAttribute("list", list);

        } catch (Exception e) {
            e.printStackTrace();
        }

        RequestDispatcher rd = request.getRequestDispatcher("owner-report.jsp");
        rd.forward(request, response);
    }
}
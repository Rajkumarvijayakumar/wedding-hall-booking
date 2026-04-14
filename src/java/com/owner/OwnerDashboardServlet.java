package com.owner;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/OwnerDashboardServlet")
public class OwnerDashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                        HttpServletResponse response)
            throws ServletException, IOException {

        int totalHalls = 0;
        int activeBookings = 0;
        double revenue = 0;

        try {
            Connection con = DBConnection.getConnection();

            HttpSession session = request.getSession(false);

            if (session == null || session.getAttribute("ownerId") == null) {
                response.sendRedirect("owner-login.jsp");
                return;
            }

            int ownerId = (int) session.getAttribute("ownerId");

            System.out.println("OWNER ID = " + ownerId);

            // ✅ TOTAL HALLS
           PreparedStatement ps1 = con.prepareStatement(
"SELECT COUNT(*) FROM halls WHERE owner_id=? AND status='APPROVED'");
            ps1.setInt(1, ownerId);
            ResultSet rs1 = ps1.executeQuery();

            if (rs1.next()) {
                totalHalls = rs1.getInt(1);
            }

         
           // ACTIVE BOOKINGS
PreparedStatement ps2 = con.prepareStatement(
"SELECT COUNT(*) AS total FROM bookings " +
"WHERE status IN ('APPROVED','CONFIRMED') AND hall_id IN " +
"(SELECT id FROM halls WHERE owner_id=?)"
);

ps2.setInt(1, ownerId);

ResultSet rs2 = ps2.executeQuery();

if (rs2.next()) {
    activeBookings = rs2.getInt("total");
}

System.out.println("ACTIVE BOOKINGS = " + activeBookings);

// REVENUE
PreparedStatement ps3 = con.prepareStatement(
"SELECT IFNULL(SUM(IFNULL(b.total_amount,0)),0) FROM bookings b " +
"WHERE b.status='APPROVED' AND b.hall_id IN " +
"(SELECT id FROM halls WHERE owner_id=?)");
ps3.setInt(1, ownerId);
            ResultSet rs3 = ps3.executeQuery();

            if (rs3.next()) {
                revenue = rs3.getDouble(1);
            }

            request.setAttribute("totalHalls", totalHalls);
            request.setAttribute("activeBookings", activeBookings);
            request.setAttribute("revenue", revenue);

            RequestDispatcher rd = request.getRequestDispatcher("owner-dashboard.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
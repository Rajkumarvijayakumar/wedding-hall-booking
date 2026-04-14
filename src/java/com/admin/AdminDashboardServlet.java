//package com.admin;
//
//import com.db.DBConnection;
//import java.io.IOException;
//import java.sql.*;
//import javax.servlet.*;
//import javax.servlet.http.*;
//import javax.servlet.annotation.WebServlet;
//
//@WebServlet("/adminDashboard")
//public class AdminDashboardServlet extends HttpServlet {
//
//    protected void doGet(HttpServletRequest request, HttpServletResponse response)
//            throws ServletException, IOException {
//
//        int total = 0, pending = 0, approved = 0, maintenance = 0;
//
//        try {
//            Connection con = DBConnection.getConnection();
//
//            PreparedStatement ps1 = con.prepareStatement("SELECT COUNT(*) FROM halls");
//            ResultSet rs1 = ps1.executeQuery();
//            if (rs1.next()) total = rs1.getInt(1);
//
//            PreparedStatement ps2 = con.prepareStatement("SELECT COUNT(*) FROM halls WHERE status='PENDING'");
//            ResultSet rs2 = ps2.executeQuery();
//            if (rs2.next()) pending = rs2.getInt(1);
//
//            PreparedStatement ps3 = con.prepareStatement("SELECT COUNT(*) FROM halls WHERE status='APPROVED'");
//            ResultSet rs3 = ps3.executeQuery();
//            if (rs3.next()) approved = rs3.getInt(1);
//
//            PreparedStatement ps4 = con.prepareStatement("SELECT COUNT(*) FROM halls WHERE status='MAINTENANCE'");
//            ResultSet rs4 = ps4.executeQuery();
//            if (rs4.next()) maintenance = rs4.getInt(1);
//
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//
//        request.setAttribute("totalHalls", total);
//        request.setAttribute("pendingHalls", pending);
//        request.setAttribute("approvedHalls", approved);
//        request.setAttribute("maintenanceHalls", maintenance);
//
//        request.getRequestDispatcher("admin-dashboard.jsp").forward(request, response);
//    }
//}
package com.admin;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/adminDashboard") // 🔥 THIS LINE WAS MISSING
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int totalHalls = 0;
        int pendingHalls = 0;
        int approvedHalls = 0;
        int maintenanceHalls = 0;

        try {
            Connection con = DBConnection.getConnection();

            // Total Halls
            PreparedStatement ps1 = con.prepareStatement(
                "SELECT COUNT(*) FROM halls");
            ResultSet rs1 = ps1.executeQuery();
            if (rs1.next()) {
                totalHalls = rs1.getInt(1);
            }

            // Pending (SAFE UPPER)
            PreparedStatement ps2 = con.prepareStatement(
                "SELECT COUNT(*) FROM halls WHERE UPPER(status)='PENDING'");
            ResultSet rs2 = ps2.executeQuery();
            if (rs2.next()) {
                pendingHalls = rs2.getInt(1);
            }

            // Approved
            PreparedStatement ps3 = con.prepareStatement(
                "SELECT COUNT(*) FROM halls WHERE UPPER(status)='APPROVED'");
            ResultSet rs3 = ps3.executeQuery();
            if (rs3.next()) {
                approvedHalls = rs3.getInt(1);
            }

            // Maintenance
            PreparedStatement ps4 = con.prepareStatement(
                "SELECT COUNT(*) FROM halls WHERE UPPER(status)='MAINTENANCE'");
            ResultSet rs4 = ps4.executeQuery();
            if (rs4.next()) {
                maintenanceHalls = rs4.getInt(1);
            }

            // 🔥 DEBUG PRINT (REMOVE LATER)
            System.out.println("Total: " + totalHalls);
            System.out.println("Pending: " + pendingHalls);
            System.out.println("Approved: " + approvedHalls);
            System.out.println("Maintenance: " + maintenanceHalls);

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("totalHalls", totalHalls);
        request.setAttribute("pendingHalls", pendingHalls);
        request.setAttribute("approvedHalls", approvedHalls);
        request.setAttribute("maintenanceHalls", maintenanceHalls);

        RequestDispatcher rd = request.getRequestDispatcher("admin-dashboard.jsp");
        rd.forward(request, response);
    }
}
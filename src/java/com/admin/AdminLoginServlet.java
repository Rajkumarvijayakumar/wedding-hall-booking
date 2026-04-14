package com.admin;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.http.*;

public class AdminLoginServlet extends HttpServlet {

@Override
protected void doPost(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

response.setContentType("text/html;charset=UTF-8");

String email = request.getParameter("username");
String password = request.getParameter("password");

/* trim */
if(email != null) email = email.trim();
if(password != null) password = password.trim();

/* empty check */
if(email == null || password == null ||
   email.isEmpty() || password.isEmpty()){

    response.sendRedirect("admin-login.jsp?error=empty");
    return;
}

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{

    con = DBConnection.getConnection();

    String sql = "SELECT id, full_name FROM admins WHERE BINARY email=? AND BINARY password=?";

    ps = con.prepareStatement(sql);
    ps.setString(1,email);
    ps.setString(2,password);

    rs = ps.executeQuery();

    if(rs.next()){

        HttpSession session = request.getSession(true);

        session.setAttribute("adminId",rs.getInt("id"));
        session.setAttribute("adminName",rs.getString("full_name"));

        // ✅ correct redirect
 response.sendRedirect(request.getContextPath() + "/adminDashboard");

    }else{

        // ❌ login fail → back to login
        response.sendRedirect("admin-login.jsp?error=invalid");

    }

}catch(Exception e){

    e.printStackTrace();
    response.getWriter().println("Login Error: "+e.getMessage());

}finally{

    try{
        if(rs!=null) rs.close();
        if(ps!=null) ps.close();
        if(con!=null) con.close();
    }catch(Exception e){
        e.printStackTrace();
    }

}

}
}
//package com.admin;
//
//import com.db.DBConnection;
//import java.io.IOException;
//import java.sql.*;
//import javax.servlet.*;
//import javax.servlet.http.*;
//import javax.servlet.annotation.WebServlet;
//
//@WebServlet("/adminDashboard")   // ✅ IMPORTANT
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
//            // Total halls
//            PreparedStatement ps1 = con.prepareStatement("SELECT COUNT(*) FROM halls");
//            ResultSet rs1 = ps1.executeQuery();
//            if (rs1.next()) total = rs1.getInt(1);
//
//            // Pending
//            PreparedStatement ps2 = con.prepareStatement(
//                "SELECT COUNT(*) FROM halls WHERE status='PENDING'");
//            ResultSet rs2 = ps2.executeQuery();
//            if (rs2.next()) pending = rs2.getInt(1);
//
//            // Approved
//            PreparedStatement ps3 = con.prepareStatement(
//                "SELECT COUNT(*) FROM halls WHERE status='APPROVED'");
//            ResultSet rs3 = ps3.executeQuery();
//            if (rs3.next()) approved = rs3.getInt(1);
//
//            // Maintenance
//            PreparedStatement ps4 = con.prepareStatement(
//                "SELECT COUNT(*) FROM halls WHERE status='MAINTENANCE'");
//            ResultSet rs4 = ps4.executeQuery();
//            if (rs4.next()) maintenance = rs4.getInt(1);
//
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//
//        // ✅ Send to JSP
//        request.setAttribute("totalHalls", total);
//        request.setAttribute("pendingHalls", pending);
//        request.setAttribute("approvedHalls", approved);
//        request.setAttribute("maintenanceHalls", maintenance);
//
//        request.getRequestDispatcher("admin-dashboard.jsp").forward(request, response);
//    }
//}
package com.owner;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ApproveBookingServlet")
public class ApproveBookingServlet extends HttpServlet {

protected void doPost(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

String bookingId = request.getParameter("bookingId");

Connection con = null;
PreparedStatement ps = null;

try{

con = DBConnection.getConnection();

/* 🔥 APPROVE BOOKING ONLY */
String sql = "UPDATE bookings SET status='APPROVED' WHERE id=?";

ps = con.prepareStatement(sql);
ps.setString(1, bookingId);

ps.executeUpdate();

/* 🔁 back to owner page */
response.sendRedirect("OwnerBookingServlet");

}
catch(Exception e){
e.printStackTrace();
response.getWriter().println("Error: " + e.getMessage());
}

}
}
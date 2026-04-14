package com.owner;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/OwnerBookingServlet")
public class OwnerBookingServlet extends HttpServlet {

protected void doGet(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

/* 🔥 list store panna */
ArrayList<String[]> bookingList = new ArrayList<>();

try{

con = DBConnection.getConnection();

/* 🔥 Pending bookings mattum */
String sql = "SELECT * FROM bookings ORDER BY id DESC";

ps = con.prepareStatement(sql);
rs = ps.executeQuery();

while(rs.next()){

String[] booking = new String[12];

booking[0] = rs.getString("id");
booking[1] = rs.getString("hall_id");
booking[2] = rs.getString("user_name");
booking[3] = rs.getString("festival_name");
booking[4] = rs.getString("booking_date");
booking[5] = rs.getString("event_time");
booking[6] = rs.getString("guest_count");
booking[7] = rs.getString("status");
booking[8] = rs.getString("payment_status");
booking[9] = rs.getString("total_amount");
booking[10] = rs.getString("advance_amount");
booking[11] = rs.getString("balance_amount");

bookingList.add(booking);
}

/* send to JSP */
request.setAttribute("bookings", bookingList);
request.getRequestDispatcher("owner-bookings.jsp").forward(request,response);

}
catch(Exception e){
e.printStackTrace();
response.getWriter().println("Error: " + e.getMessage());
}

}
}
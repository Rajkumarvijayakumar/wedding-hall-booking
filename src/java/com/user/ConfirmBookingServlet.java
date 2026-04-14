package com.user;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/ConfirmBookingServlet")
public class ConfirmBookingServlet extends HttpServlet {

protected void doPost(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

String hallId = request.getParameter("hallId");
String userName = request.getParameter("userName");
String festivalName = request.getParameter("festivalName");
String bookingDate = request.getParameter("bookingDate");
String eventTime = request.getParameter("eventTime");
String guestCount = request.getParameter("guestCount");

/* retain values */
request.setAttribute("userName", userName);
request.setAttribute("festivalName", festivalName);
request.setAttribute("bookingDate", bookingDate);
request.setAttribute("eventTime", eventTime);
request.setAttribute("guestCount", guestCount);

/* validation */

if(userName == null || userName.trim().equals("")){
request.setAttribute("errorUser","Enter your name");
request.getRequestDispatcher("booking.jsp?hallId="+hallId).forward(request,response);
return;
}

if(festivalName == null || festivalName.trim().equals("")){
request.setAttribute("errorFestival","Enter festival name");
request.getRequestDispatcher("booking.jsp?hallId="+hallId).forward(request,response);
return;
}

if(bookingDate == null || bookingDate.trim().equals("")){
request.setAttribute("errorDate","Select booking date");
request.getRequestDispatcher("booking.jsp?hallId="+hallId).forward(request,response);
return;
}

if(eventTime == null || eventTime.trim().equals("")){
request.setAttribute("errorTime","Select event time");
request.getRequestDispatcher("booking.jsp?hallId="+hallId).forward(request,response);
return;
}

if(guestCount == null || guestCount.trim().equals("")){
request.setAttribute("errorGuest","Enter guest count");
request.getRequestDispatcher("booking.jsp?hallId="+hallId).forward(request,response);
return;
}

Connection con = null;
PreparedStatement ps = null;
PreparedStatement ps1 = null;
ResultSet rs = null;

try{

con = DBConnection.getConnection();

/* 🔥 STEP 1: get hall price */
String getPrice = "SELECT amount FROM halls WHERE id=?";
ps1 = con.prepareStatement(getPrice);
ps1.setString(1, hallId);

rs = ps1.executeQuery();

double totalAmount = 0;

if(rs.next()){
    totalAmount = rs.getDouble("amount");
}

/* 🔥 STEP 2: insert booking */
String sql = "INSERT INTO bookings(hall_id,user_name,festival_name,booking_date,event_time,guest_count,status,payment_status,total_amount,advance_amount,balance_amount) VALUES(?,?,?,?,?,?,?,?,?,?,?)";

ps = con.prepareStatement(sql);

ps.setString(1,hallId);
ps.setString(2,userName);
ps.setString(3,festivalName);
ps.setString(4,bookingDate);
ps.setString(5,eventTime);
ps.setString(6,guestCount);

/* status & payment */
ps.setString(7,"PENDING");
ps.setString(8,"NOT_PAID");

/* 🔥 hall price auto set */
ps.setDouble(9,totalAmount);

/* advance & balance initially 0 */
ps.setDouble(10,0);
ps.setDouble(11,totalAmount); // full amount balance

ps.executeUpdate();

/* redirect */
response.sendRedirect("UserBookingStatusServlet?userName=" + userName);

}
catch(Exception e){
e.printStackTrace();
response.getWriter().println("Booking Error: " + e.getMessage());
}

}
}
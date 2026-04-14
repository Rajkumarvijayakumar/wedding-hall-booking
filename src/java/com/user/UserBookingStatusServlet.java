package com.user;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UserBookingStatusServlet")
public class UserBookingStatusServlet extends HttpServlet {

protected void doGet(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

String userName = request.getParameter("userName");

Connection con = null;

try{

con = DBConnection.getConnection();

/* 🔥 latest booking மட்டும் */
String sql = "SELECT * FROM bookings WHERE user_name=? ORDER BY id DESC LIMIT 1";

PreparedStatement ps = con.prepareStatement(sql);
ps.setString(1, userName);

ResultSet rs = ps.executeQuery();

if(rs.next()){
    request.setAttribute("booking", rs);
}

request.getRequestDispatcher("user-booking-status.jsp").forward(request,response);

}
catch(Exception e){
e.printStackTrace();
}

}
}
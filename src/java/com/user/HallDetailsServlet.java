package com.user;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/HallDetailsServlet")
public class HallDetailsServlet extends HttpServlet {

protected void doGet(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

String id = request.getParameter("id");

try{

Connection con = DBConnection.getConnection();

String sql = "SELECT * FROM halls WHERE id=?";

PreparedStatement ps = con.prepareStatement(sql);

ps.setString(1,id);

ResultSet rs = ps.executeQuery();

if(rs.next()){

request.setAttribute("hallId", rs.getString("id"));
request.setAttribute("location", rs.getString("location"));
request.setAttribute("sitting", rs.getString("sitting_capacity"));
request.setAttribute("dining", rs.getString("dining_capacity"));
request.setAttribute("ac", rs.getString("ac_type"));
request.setAttribute("parking", rs.getString("parking_type"));
request.setAttribute("lift", rs.getString("lift"));
request.setAttribute("amount", rs.getString("amount"));
request.setAttribute("hallImage", rs.getString("hall_image"));
request.setAttribute("sittingImage", rs.getString("sitting_image"));
request.setAttribute("diningImage", rs.getString("dining_image"));
request.setAttribute("parkingImage", rs.getString("parking_image"));

}

RequestDispatcher rd =
request.getRequestDispatcher("hall-details.jsp");

rd.forward(request,response);

}catch(Exception e){
e.printStackTrace();
}

}

}
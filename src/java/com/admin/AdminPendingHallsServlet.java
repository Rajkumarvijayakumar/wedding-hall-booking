package com.admin;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.http.*;

public class AdminPendingHallsServlet extends HttpServlet {

protected void doGet(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

ArrayList<String[]> halls = new ArrayList<>();

try{

Connection con = DBConnection.getConnection();

String sql = "SELECT id, location, sitting_capacity, dining_capacity, ac_type, parking_type, lift FROM halls WHERE status='PENDING'";

PreparedStatement ps = con.prepareStatement(sql);

ResultSet rs = ps.executeQuery();

while(rs.next()){

String[] hall = new String[7];

hall[0] = rs.getString("id");
hall[1] = rs.getString("location");
hall[2] = rs.getString("sitting_capacity");
hall[3] = rs.getString("dining_capacity");
hall[4] = rs.getString("ac_type");
hall[5] = rs.getString("parking_type");
hall[6] = rs.getString("lift");

halls.add(hall);

}

request.setAttribute("pendingHalls", halls);

RequestDispatcher rd = request.getRequestDispatcher("admin-approval.jsp");
rd.forward(request,response);

}
catch(Exception e){
e.printStackTrace();
}

}

}
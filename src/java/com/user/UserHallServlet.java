package com.user;

import com.db.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UserHallServlet")
public class UserHallServlet extends HttpServlet {

protected void doGet(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

ArrayList<String[]> halls = new ArrayList<>();

try{

Connection con = DBConnection.getConnection();

String sql = "SELECT * FROM halls WHERE status='APPROVED'";

PreparedStatement ps = con.prepareStatement(sql);

ResultSet rs = ps.executeQuery();

while(rs.next()){

String[] hall = new String[9];

hall[0] = rs.getString("id");
hall[1] = rs.getString("location");
hall[2] = rs.getString("sitting_capacity");
hall[3] = rs.getString("dining_capacity");
hall[4] = rs.getString("ac_type");
hall[5] = rs.getString("parking_type");
hall[6] = rs.getString("lift");
hall[7] = rs.getString("hall_image");
hall[8] = rs.getString("amount");   // ⭐ amount

halls.add(hall);

}

request.setAttribute("approvedHalls", halls);

RequestDispatcher rd =
request.getRequestDispatcher("user-halls.jsp");

rd.forward(request,response);

}catch(Exception e){
e.printStackTrace();
}

}
}
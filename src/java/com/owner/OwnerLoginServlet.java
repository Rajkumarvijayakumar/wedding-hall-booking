package com.owner;

import com.db.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.*;

public class OwnerLoginServlet extends HttpServlet {

@Override
protected void doPost(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

String email = request.getParameter("email");
String password = request.getParameter("password");

/* trim spaces */

if(email != null) email = email.trim();
if(password != null) password = password.trim();

/* empty check */

if(email == null || password == null ||
email.isEmpty() || password.isEmpty()){

response.sendRedirect("owner-login.jsp?error=empty");
return;

}

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{

con = DBConnection.getConnection();

/* EXACT MATCH LOGIN */

String sql = "SELECT * FROM owners WHERE BINARY email=? AND BINARY password=?";

ps = con.prepareStatement(sql);

ps.setString(1,email);
ps.setString(2,password);

rs = ps.executeQuery();

if(rs.next()){

HttpSession session = request.getSession(true);

session.setAttribute("ownerId",rs.getInt("id"));
session.setAttribute("ownerName",rs.getString("full_name"));
session.setAttribute("ownerEmail",rs.getString("email"));

response.sendRedirect("OwnerDashboardServlet");

}
else{

response.sendRedirect("owner-login.jsp?error=invalid");

}

}
catch(Exception e){

e.printStackTrace();
response.getWriter().println("Login Error: "+e.getMessage());

}
finally{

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
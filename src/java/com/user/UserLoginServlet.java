package com.user;

import com.db.DBConnection;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.*;

public class UserLoginServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

String email = request.getParameter("email");
String password = request.getParameter("password");

/* trim spaces */

if(email != null) email = email.trim();
if(password != null) password = password.trim();

/* empty check */

if(email == null || password == null ||
email.isEmpty() || password.isEmpty()){

response.sendRedirect("user-login.jsp?error=empty");
return;

}

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{

con = DBConnection.getConnection();

/* EXACT LOGIN */

String sql = "SELECT * FROM users WHERE BINARY email=? AND BINARY password=?";

ps = con.prepareStatement(sql);

ps.setString(1,email);
ps.setString(2,password);

rs = ps.executeQuery();

if(rs.next()){

HttpSession session = request.getSession(true);

session.setAttribute("userName",rs.getString("full_name"));
session.setAttribute("userEmail",rs.getString("email"));
session.setAttribute("userId",rs.getInt("id"));

response.sendRedirect("DashboardServlet");

}
else{

response.sendRedirect("user-login.jsp?error=invalid");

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
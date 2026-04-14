package com.owner;

import com.db.DBConnection;
import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.MultipartConfig;

@MultipartConfig
public class UpdateHallServlet extends HttpServlet {

protected void doPost(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

Connection con = null;
PreparedStatement ps = null;

try{

String hallId = request.getParameter("hallId");
String location = request.getParameter("location");
String sitting = request.getParameter("sitting");
String dining = request.getParameter("dining");
String ac = request.getParameter("ac");
String parking = request.getParameter("parking");
String lift = request.getParameter("lift");

Part hallImage = request.getPart("hallImage");
Part sittingImage = request.getPart("sittingImage");
Part diningImage = request.getPart("diningImage");
Part parkingImage = request.getPart("parkingImage");

String uploadPath = getServletContext().getRealPath("") + File.separator + "uploads";

File uploadDir = new File(uploadPath);
if(!uploadDir.exists()){
uploadDir.mkdir();
}

String hallImageName = null;
String sittingImageName = null;
String diningImageName = null;
String parkingImageName = null;

/* Upload images only if selected */

if(hallImage != null && hallImage.getSize() > 0){
hallImageName = hallImage.getSubmittedFileName();
hallImage.write(uploadPath + File.separator + hallImageName);
}

if(sittingImage != null && sittingImage.getSize() > 0){
sittingImageName = sittingImage.getSubmittedFileName();
sittingImage.write(uploadPath + File.separator + sittingImageName);
}

if(diningImage != null && diningImage.getSize() > 0){
diningImageName = diningImage.getSubmittedFileName();
diningImage.write(uploadPath + File.separator + diningImageName);
}

if(parkingImage != null && parkingImage.getSize() > 0){
parkingImageName = parkingImage.getSubmittedFileName();
parkingImage.write(uploadPath + File.separator + parkingImageName);
}

con = DBConnection.getConnection();

/* Dynamic SQL */

String sql = "UPDATE halls SET location=?, sitting_capacity=?, dining_capacity=?, ac_type=?, parking_type=?, lift=?";

if(hallImageName != null){
sql += ", hall_image=?";
}

if(sittingImageName != null){
sql += ", sitting_image=?";
}

if(diningImageName != null){
sql += ", dining_image=?";
}

if(parkingImageName != null){
sql += ", parking_image=?";
}

sql += ", status='APPROVED' WHERE id=?";

ps = con.prepareStatement(sql);

int i = 1;

ps.setString(i++, location);
ps.setString(i++, sitting);
ps.setString(i++, dining);
ps.setString(i++, ac);
ps.setString(i++, parking);
ps.setString(i++, lift);

if(hallImageName != null){
ps.setString(i++, hallImageName);
}

if(sittingImageName != null){
ps.setString(i++, sittingImageName);
}

if(diningImageName != null){
ps.setString(i++, diningImageName);
}

if(parkingImageName != null){
ps.setString(i++, parkingImageName);
}

ps.setString(i++, hallId);

ps.executeUpdate();

response.sendRedirect("OwnerHallDetailsServlet");

}
catch(Exception e){
e.printStackTrace();
response.getWriter().println("Update Failed: " + e.getMessage());
}
finally{
try{
if(ps != null) ps.close();
if(con != null) con.close();
}catch(Exception e){}
}

}

protected void doGet(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

response.sendRedirect("OwnerHallDetailsServlet");

}

}
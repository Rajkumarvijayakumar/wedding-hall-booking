package com.owner;

import com.db.DBConnection;
import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.*;
import javax.servlet.http.Part;

@MultipartConfig(
fileSizeThreshold = 1024 * 1024 * 2,
maxFileSize = 1024 * 1024 * 10,
maxRequestSize = 1024 * 1024 * 50
)
public class AddHallServlet extends HttpServlet {

@Override
protected void doPost(HttpServletRequest request,
HttpServletResponse response)
throws ServletException, IOException {

response.setContentType("text/html;charset=UTF-8");

HttpSession session = request.getSession(false);

if (session == null || session.getAttribute("ownerId") == null) {
response.sendRedirect("owner-login.jsp");
return;
}

int ownerId = (Integer) session.getAttribute("ownerId");

/* form data */

String location = request.getParameter("location");
String sittingStr = request.getParameter("sittingCapacity");
String diningStr = request.getParameter("diningCapacity");
String acType = request.getParameter("acType");
String parkingType = request.getParameter("parkingType");
String lift = request.getParameter("lift");
String amountStr = request.getParameter("amount");

if(location == null || location.trim().isEmpty()
|| sittingStr == null || diningStr == null
|| amountStr == null){

response.getWriter().println("Required fields missing!");
return;

}

int sittingCapacity;
int diningCapacity;
int amount;

try{

sittingCapacity = Integer.parseInt(sittingStr.trim());
diningCapacity = Integer.parseInt(diningStr.trim());
amount = Integer.parseInt(amountStr.trim());

}catch(NumberFormatException e){

response.getWriter().println("Invalid number value!");
return;

}

/* upload path */

String uploadPath = System.getProperty("java.io.tmpdir") + File.separator + "hall_uploads";

File uploadDir = new File(uploadPath);

if(!uploadDir.exists()){
uploadDir.mkdirs();
}

/* save images */

String hallImageName = saveFile(request.getPart("hallImage"), uploadPath);
String sittingImageName = saveFile(request.getPart("sittingImage"), uploadPath);
String diningImageName = saveFile(request.getPart("diningImage"), uploadPath);
String parkingImageName = saveFile(request.getPart("parkingImage"), uploadPath);

Connection con = null;
PreparedStatement ps = null;

try{

con = DBConnection.getConnection();

/* amount column added */

String sql = "INSERT INTO halls(owner_id,location,sitting_capacity,dining_capacity,ac_type,parking_type,lift,amount,hall_image,sitting_image,dining_image,parking_image,status) VALUES(?,?,?,?,?,?,?,?,?,?,?,?, 'PENDING')";

ps = con.prepareStatement(sql);

ps.setInt(1,ownerId);
ps.setString(2,location);
ps.setInt(3,sittingCapacity);
ps.setInt(4,diningCapacity);
ps.setString(5,acType);
ps.setString(6,parkingType);
ps.setString(7,lift);
ps.setInt(8,amount);
ps.setString(9,hallImageName);
ps.setString(10,sittingImageName);
ps.setString(11,diningImageName);
ps.setString(12,parkingImageName);

ps.executeUpdate();

response.sendRedirect("OwnerDashboardServlet?msg=hall_added");

}catch(Exception e){

e.printStackTrace();
response.getWriter().println("Database Error: "+e.getMessage());

}
finally{

try{

if(ps!=null) ps.close();
if(con!=null) con.close();

}catch(Exception e){
e.printStackTrace();
}

}

}

/* file save */

private String saveFile(Part part,String uploadPath) throws IOException{

if(part==null || part.getSize()==0){
return null;
}

String fileName = part.getSubmittedFileName();

File file = new File(uploadPath + File.separator + fileName);

part.write(file.getAbsolutePath());

return fileName;

}

}
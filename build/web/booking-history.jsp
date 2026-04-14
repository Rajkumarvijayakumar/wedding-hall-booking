<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>

<%
ArrayList<String[]> bookings =
(ArrayList<String[]>) request.getAttribute("bookings");
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Booking | JB Hall</title>

<link rel="stylesheet" href="css/booking-history.css">

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
</head>

<body>

<nav class="main-nav">
    <div class="brand">✦ JB Hall</div>
    <div class="links">
        <a href="user-dashboard.jsp">Back</a>
    </div>
</nav>

<section class="booking-section">

<h1 class="title reveal">My Booking</h1>

<div class="table-card reveal">

<table class="booking-table">

<thead>
<tr>
<th>Booking ID</th>
<th>Hall Location</th>
<th>Festival</th>
<th>Date</th>
<th>Time</th>
<th>Guests</th>
<th>Status</th>
<th>Action</th>
</tr>
</thead>

<tbody>

<%
if(bookings != null && !bookings.isEmpty()){

for(String[] b : bookings){

// ✅ SAFE FETCH
String status = (b[6] != null) ? b[6] : "UNKNOWN";
String balanceStr = (b.length > 9 && b[9] != null) ? b[9] : "0";

double bal = 0;
try {
    bal = Double.parseDouble(balanceStr);
} catch(Exception e){
    bal = 0;
}
%>

<tr>

<td><%= b[0] != null ? b[0] : "" %></td>
<td><%= b[1] != null ? b[1] : "" %></td>
<td><%= b[2] != null ? b[2] : "" %></td>
<td><%= b[3] != null ? b[3] : "" %></td>
<td><%= b[4] != null ? b[4] : "" %></td>
<td><%= b[5] != null ? b[5] : "" %></td>

<!-- STATUS -->
<td>
<%
if("PENDING".equalsIgnoreCase(status)){
%>
<span class="status pending">PENDING</span>
<%
}else if("APPROVED".equalsIgnoreCase(status)){
%>
<span class="status approved">APPROVED</span>
<%
}else if("PAID".equalsIgnoreCase(status)){
%>
<span class="status completed">COMPLETED</span>
<%
}else{
%>
<span class="status pending">UNKNOWN</span>
<%
}
%>
</td>

<!-- ACTION -->
<td>

<%
if("APPROVED".equalsIgnoreCase(status) && bal > 0){
%>
<a href="PaymentPageServlet?bookingId=<%= b[0] %>" class="pay-btn">
Pay Now
</a>

<%
}else if("PAID".equalsIgnoreCase(status) || bal == 0){
%>
<span style="color:green;font-weight:600;">Paid ✅</span>

<%
}else{
%>
<span style="color:#999;">---</span>
<%
}
%>

</td>

</tr>

<%
}
}else{
%>

<tr>
<td colspan="8" class="no-data">
No History Found 
</td>
</tr>

<%
}
%>

</tbody>

</table>

</div>

</section>

<script src="js/booking-history.js"></script>

</body>
</html>
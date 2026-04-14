<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%
ArrayList<String[]> bookings = (ArrayList<String[]>) request.getAttribute("bookings");
%>

<!DOCTYPE html>
<html>
<head>
<title>Owner Dashboard</title>

<link rel="stylesheet" href="css/owner-booking.css">

</head>
<body>

<!-- HEADER -->
<div class="header">
    <h2>✦ JB Hall Owner</h2>
    <div class="nav-links">
        <a href="OwnerDashboardServlet">Dashboard</a>
        <a href="owner-add-hall.jsp">Register Halls</a>
        <a href="OwnerHallDetailsServlet">Manage Halls</a>
        <a href="OwnerBookingServlet">Bookings</a>
        <a href="ReportsServlet">Review</a>
        <a href="OwnerLogoutServlet">Logout</a>
    </div>
</div>

<!-- CONTENT -->
<div class="container">

<h1>Booking Requests</h1>

<table>
<thead>
<tr>
<th>ID</th>
<th>User</th>
<th>Festival</th>
<th>Date</th>
<th>Time</th>
<th>Guests</th>
<th>Status</th>
<th>Payment</th>
<th>Amount Details</th>
<th>Action</th>
</tr>
</thead>

<tbody>

<% if(bookings != null && bookings.size() > 0){
for(String[] b : bookings){

String status = (b[7] == null) ? "PENDING" : b[7];
String payment = (b[8] == null) ? "NOT_PAID" : b[8];

String total = (b[9] == null || b[9].equals("null")) ? "0" : b[9];
String advance = (b[10] == null || b[10].equals("null")) ? "0" : b[10];
String balance = (b[11] == null || b[11].equals("null")) ? "0" : b[11];
%>

<tr>

<td><%=b[0]%></td>
<td><%=b[2]%></td>
<td><%=b[3]%></td>
<td><%=b[4]%></td>
<td><%=b[5]%></td>
<td><%=b[6]%></td>

<td>
    <span class="status <%=status%>"><%=status%></span>
</td>

<td><%=payment%></td>

<!-- 🔥 Amount Details -->
<td>
    ₹<%=total%> <br>
    Paid: ₹<%=advance%> <br>
    Balance: ₹<%=balance%>
</td>

<td>

<% if(status.equals("PENDING")){ %>

<form action="ApproveBookingServlet" method="post" style="display:inline;">
    <input type="hidden" name="bookingId" value="<%=b[0]%>">
    <button class="approve">Approve</button>
</form>

<form action="<%= request.getContextPath() %>/RejectBookingServlet" method="post" style="display:inline;">
    <input type="hidden" name="bookingId" value="<%= b[0].trim() %>">
    <button type="submit" style="background:red;color:white;border:none;padding:6px 12px;border-radius:5px;">
        Reject
    </button>
</form>

<% } else if(status.equals("APPROVED") || status.equals("CONFIRMED")) { %>

<span class="approved-text">✔ Approved</span>

<% } else if(status.equals("REJECTED")) { %>

<span class="reject-text">❌ Rejected</span>

<% } %>

</td>

</tr>

<% } } else { %>

<tr>
<td colspan="10" style="text-align:center;">No bookings available</td>
</tr>

<% } %>

</tbody>
</table>

</div>

</body>
</html>
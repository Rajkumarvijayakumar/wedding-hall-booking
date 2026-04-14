<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>

<%
HttpSession ownerSession = request.getSession(false);

if(ownerSession == null || ownerSession.getAttribute("ownerId") == null){
    response.sendRedirect("owner-login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Hall Details | JB Hall</title>

<link rel="stylesheet" href="css/owner-hall-details.css">

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">

</head>

<body>

<nav class="owner-nav">

<div class="brand">✦ JB Hall</div>

<div class="nav-links">
        <a href="OwnerDashboardServlet">Dashboard</a>
        <a href="owner-add-hall.jsp">Register Halls</a>
        <a href="OwnerHallDetailsServlet">Manage Halls</a>
        <a href="OwnerBookingServlet">Bookings</a>
        <a href="ReportsServlet">Review</a>
        <a href="OwnerLogoutServlet">Logout</a>
    </div>

</nav>

<section class="hall-container">

<h1 class="title">My Hall Details</h1>

<div class="table-card">

<table class="hall-table">

<thead>
<tr>
<th>Hall ID</th>
<th>Location</th>
<th>Sitting</th>
<th>Dining</th>
<th>AC</th>
<th>Parking</th>
<th>Lift</th>
<th>Status</th>
<th>Action</th>
</tr>
</thead>

<tbody>

<%
ArrayList<String[]> halls =
(ArrayList<String[]>) request.getAttribute("halls");

if(halls != null && halls.size() > 0){

for(String[] hall : halls){

String status = hall[7];
%>

<tr>

<td><%= hall[0] %></td>
<td><%= hall[1] %></td>
<td><%= hall[2] %></td>
<td><%= hall[3] %></td>
<td><%= hall[4] %></td>
<td><%= hall[5] %></td>
<td><%= hall[6] %></td>

<!-- STATUS COLUMN -->

<td>

<%
if("APPROVED".equals(status)){
%>

<span class="status approved">APPROVED</span>

<%
}else if("REJECTED".equals(status)){
%>

<span class="status rejected">REJECTED</span>

<%
}else if("MAINTENANCE".equals(status)){
%>

<span class="status maintenance">MAINTENANCE</span>

<%
}else{
%>

<span class="status pending">PENDING</span>

<%
}
%>

</td>

<!-- ACTION COLUMN -->

<td>

<%
if("APPROVED".equals(status)){
%>

<form action="PutUnderMaintenanceServlet" method="post">
<input type="hidden" name="hallId" value="<%= hall[0] %>">

<button class="maintenance-btn">
Maintenance
</button>

</form>

<%
}else if("MAINTENANCE".equals(status)){
%>

<a href="EditHallServlet?id=<%= hall[0] %>" class="update-btn">
Update Hall
</a>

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
<td colspan="9">No halls found</td>
</tr>

<%
}
%>

</tbody>

</table>

</div>

</section>

</body>
</html>
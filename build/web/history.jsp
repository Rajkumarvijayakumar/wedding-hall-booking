<%-- 
    Document   : history
    Created on : 29-Mar-2026, 2:46:30 pm
    Author     : Smiley Raj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>


<!DOCTYPE html>
<html>
<head>
<title>Booking History</title>
   <link rel="stylesheet" href="<%= request.getContextPath() %>/css/history.css">
</head>
<body>
<nav class="dashboard-nav">
    <div class="brand">✦ JB Hall Admin</div>
 <div class="nav-links">
    <a href="<%= request.getContextPath() %>/adminDashboard">Dashboard</a>
    <a href="<%= request.getContextPath() %>/AdminPendingHallsServlet">Manage Halls</a>
    <a href="<%= request.getContextPath() %>/pendingHalls">Pending</a>
    <a href="<%= request.getContextPath() %>/approvedHalls">Approval</a>
    <a href="<%= request.getContextPath() %>/maintenanceHalls">Maintenance</a>
    <a href="<%= request.getContextPath() %>/history">History</a>
    <a href="AdminLogoutServlet">Logout</a>
</div>
</nav>
<h1 class="title">📜 Booking History</h1>

<table class="table">

<thead>
<tr>
    <th>User</th>
    <th>Hall</th>
    <th>Booking</th>
    <th>Payment</th>
    <th>Rating</th>
    <th>Review</th>
</tr>
</thead>

<tbody>
<%
ArrayList<String[]> list = (ArrayList<String[]>) request.getAttribute("historyData");

if(list != null && !list.isEmpty()){
    for(String[] row : list){
        int rating = Integer.parseInt(row[5]);
%>

<tr>
<td><%= row[0] %></td>
<td><%= row[1] %></td>
<td><%= row[2] %></td>
<td><%= row[4] %></td>

<td>
<%
for(int i=1; i<=5; i++){
    if(i <= rating){
%>
    <span class="star filled">★</span>
<%
    } else {
%>
    <span class="star">☆</span>
<%
    }
}
%>
</td>

<td><%= row[6] %></td>
</tr>

<%
    }
} else {
%>
<tr><td colspan="6">No Data</td></tr>
<%
}
%>
</tbody>

</table>

</body>
</html>
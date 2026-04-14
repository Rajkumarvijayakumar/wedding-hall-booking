<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>

<%
ArrayList<String[]> halls =
(ArrayList<String[]>) request.getAttribute("approvedHalls");
%>

<!DOCTYPE html>
<html>
<head>

<title>Wedding Halls | JB Hall</title>

<link rel="stylesheet" href="css/user-halls.css">

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">

</head>

<body>

<!-- NAVBAR -->

<nav class="dashboard-nav">
<div class="brand">✦ JB Hall</div>

<div class="nav-links">
     <a href="DashboardServlet">Dashboard</a>

<a href="MyBookingsServlet">My Booking</a>
<a href="PaymentHistoryServlet">Payment History</a>
<a href="ReviewServlet">Review</a>
<a href="UserLogoutServlet">Logout</a>
</div>
</nav>

<section class="hall-section">

<h1 class="title">Available Wedding Halls</h1>

<div class="hall-grid">

<%

if(halls != null && halls.size() > 0){

for(String[] hall : halls){

%>

<div class="hall-card">

<div class="hall-image">
<img src="ImageServlet?name=<%= hall[7] %>" alt="Hall Image">
</div>

<div class="hall-content">

<h4>Hall ID: <%= hall[0] %></h4>

<p class="location">
<b></b>📍 <%= hall[1] %>
</p>

<a href="HallDetailsServlet?id=<%= hall[0] %>" class="view-btn">
View Details
</a>

</div>

</div>
<%
}

}else{
%>

<h2 style="text-align:center;margin-top:40px;">
No Approved Wedding Halls Available
</h2>

<%
}
%>

</div>

</section>

</body>
</html>
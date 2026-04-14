<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>

<%
ArrayList<String[]> bookings =
(ArrayList<String[]>) request.getAttribute("bookings");
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Bookings</title>

    <!-- CSS -->
    <link rel="stylesheet" href="css/my_booking.css">
</head>

<body>
<nav class="dashboard-nav">
<div class="brand">✦ JB Hall</div>

<div class="nav-links">
    <a href="DashboardServlet">Dashboard</a>
<a href="UserHallServlet">Search Hall</a>

<a href="PaymentHistoryServlet">Payment History</a>
<a href="review.jsp">Review</a>
<a href="logout.jsp">Logout</a>
</div>
</nav>
<div class="container">

<h2 class="title">My Booked Halls</h2>

<div class="cards">

<%
if (bookings != null && bookings.size() > 0) {
    for (String[] b : bookings) {
%>

  

<div class="card">

  <div class="line">
  <span class="label">🏢 Hall ID</span>
  <span class="colon">:</span>
  <span class="value"><%= b[0] %></span>
</div>

<div class="line">
  <span class="label">📍 Location</span>
  <span class="colon">:</span>
  <span class="value"><%= b[7] %></span>
</div>

<div class="line">
  <span class="label">📅 Date</span>
  <span class="colon">:</span>
  <span class="value"><%= b[1] %></span>
</div>

<div class="line">
  <span class="label">👥 Guests</span>
  <span class="colon">:</span>
  <span class="value"><%= b[2] %></span>
</div>

<div class="line">
  <span class="label">💰 Total</span>
  <span class="colon">:</span>
  <span class="value">₹<%= (b[4]==null?"0":b[4]) %></span>
</div>

<div class="line">
  <span class="label">💵 Advance</span>
  <span class="colon">:</span>
  <span class="value">₹<%= (b[5]==null?"0":b[5]) %></span>
</div>

<div class="line">
  <span class="label">💳 Balance</span>
  <span class="colon">:</span>
  <span class="value">₹<%= (b[6]==null?"0":b[6]) %></span>
</div>

<div class="status <%= b[3].toLowerCase() %>">
  <%= b[3] %>
</div>
</div>

<%
    }
} else {
%>

<p class="no-data">No Bookings Found</p>

<%
}
%>

</div>

</div>

<!-- JS -->
<script src="js/my_booking.js"></script>

</body>
</html>
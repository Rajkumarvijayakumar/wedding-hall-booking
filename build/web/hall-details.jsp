<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String hallId = (String)request.getAttribute("hallId");
String location = (String)request.getAttribute("location");
String sitting = (String)request.getAttribute("sitting");
String dining = (String)request.getAttribute("dining");
String ac = (String)request.getAttribute("ac");
String parking = (String)request.getAttribute("parking");
String lift = (String)request.getAttribute("lift");
String amount = (String)request.getAttribute("amount");

String hallImage = (String)request.getAttribute("hallImage");
String sittingImage = (String)request.getAttribute("sittingImage");
String diningImage = (String)request.getAttribute("diningImage");
String parkingImage = (String)request.getAttribute("parkingImage");
%>

<!DOCTYPE html>
<html>

<head>

<title>Hall Details | JB Hall</title>

<link rel="stylesheet" href="css/hall-details.css">

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">

</head>

<body>

<!-- NAVBAR -->

<nav class="dashboard-nav">
<div class="brand">✦ JB Hall</div>

<div class="nav-links">
     <a href="DashboardServlet">Dashboard</a>
<a href="UserHallServlet">Search Hall</a>
<a href="MyBookingsServlet">My Booking</a>
<a href="PaymentHistoryServlet">Payment History</a>
<a href="review.jsp">Review</a>
<a href="logout.jsp">Logout</a>
</div>
</nav>


<!-- HALL DETAILS -->

<section class="details-section">

<!-- LEFT SIDE GALLERY -->
<div class="gallery reveal">

<% if(hallImage != null){ %>
<img src="ImageServlet?name=<%= hallImage %>">
<% } %>

<% if(sittingImage != null){ %>
<img src="ImageServlet?name=<%= sittingImage %>">
<% } %>

<% if(diningImage != null){ %>
<img src="ImageServlet?name=<%= diningImage %>">
<% } %>

<% if(parkingImage != null){ %>
<img src="ImageServlet?name=<%= parkingImage %>">
<% } %>

</div>


<!-- RIGHT SIDE DETAILS -->
<div class="hall-info reveal">

<h1>Hall ID: <%= hallId %></h1>

<p class="location">📍 <%= location %></p>

<div class="facilities">

<p><b>Sitting Capacity :</b> <span><%= sitting %></span></p>

<p><b>Dining Capacity :</b> <span><%= dining %></span></p>

<p><b>AC :</b> <span><%= ac %></span></p>

<p><b>Parking :</b> <span><%= parking %></span></p>

<p><b>Lift :</b> <span><%= lift %></span></p>

<p class="amount">
<b>Amount :</b> 
<span>₹ <%= (amount != null ? amount : "Not Available") %></span>
</p>

</div>

<a href="BookingServlet?hallId=<%= hallId %>" class="book-btn">
Book Now
</a>

</div>

</section>

<script src="js/hall-details.js"></script>

</body>
</html>
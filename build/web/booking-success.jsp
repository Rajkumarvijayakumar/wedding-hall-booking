<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Booking Confirmed | JB Hall</title>

<link rel="stylesheet" href="css/booking-success.css">

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">

</head>

<body>

<!-- NAVBAR -->

<nav class="main-nav">

<div class="brand">✦ JB Hall</div>

<div class="links">
<a href="user-dashboard.jsp">Home</a>
<a href="UserHallServlet">Wedding Halls</a>
<a href="MyBookingsServlet">My Booking</a>
<a href="#">Contact</a>
</div>

</nav>


<!-- SUCCESS SECTION -->

<section class="success-section">

<div class="success-card reveal">

<div class="success-icon">
✔
</div>

<h1>Booking Confirmed</h1>

<p>
Your wedding hall has been successfully booked.
Our team will contact you shortly.
</p>

<div class="actions">

<a href="UserHallServlet" class="gold-btn">
Explore More Halls
</a>

<a href="MyBookingsServlet" class="outline-btn">
View My Booking
</a>

</div>

</div>

</section>

<script src="js/booking-success.js"></script>

</body>
</html>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String hallId = request.getParameter("hallId");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Book Hall | JB Hall</title>

<link rel="stylesheet" href="css/booking.css">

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
<a href="ReviewServlet">Review</a>
<a href="UserLogoutServlet">Logout</a>
</div>
</nav>


<!-- BOOKING SECTION -->

<section class="booking-section">

<div class="booking-card reveal">

<h1 class="title">Wedding Hall Booking</h1>

<form action="ConfirmBookingServlet" method="post">

<input type="hidden" name="hallId" value="<%= hallId %>">

<!-- USER NAME -->

<div class="form-group">

<label>Your Name</label>

<input type="text" name="userName" placeholder="Enter your name">

<span class="error">
<%= request.getAttribute("errorUser")==null ? "" : request.getAttribute("errorUser") %>
</span>

</div>


<!-- FESTIVAL NAME -->

<div class="form-group">

<label>Festival / Function Name</label>

<input type="text" name="festivalName" placeholder="Example: Wedding, Reception">

<span class="error">
<%= request.getAttribute("errorFestival")==null ? "" : request.getAttribute("errorFestival") %>
</span>

</div>


<!-- BOOKING DATE -->

<div class="form-group">

<label>Select Date</label>

<input type="date" name="bookingDate">

<span class="error">
<%= request.getAttribute("errorDate")==null ? "" : request.getAttribute("errorDate") %>
</span>

</div>


<!-- EVENT TIME -->

<div class="form-group">
<label>Event Time</label>
<input type="time" name="eventTime">
</div>


<!-- GUEST COUNT -->

<div class="form-group">

<label>Guest Count</label>

<input type="number" name="guestCount" placeholder="Number of guests">

<span class="error">
<%= request.getAttribute("errorGuest")==null ? "" : request.getAttribute("errorGuest") %>
</span>

</div>


<button class="book-btn">
Confirm Booking
</button>

</form>

</div>

</section>

<script src="js/booking.js"></script>

</body>
</html>
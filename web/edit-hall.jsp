<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String hallId = (String)request.getAttribute("hallId");
String location = (String)request.getAttribute("location");
String sitting = (String)request.getAttribute("sitting");
String dining = (String)request.getAttribute("dining");
String ac = (String)request.getAttribute("ac");
String parking = (String)request.getAttribute("parking");
String lift = (String)request.getAttribute("lift");
%>

<!DOCTYPE html>
<html>

<head>

<title>Edit Hall | JB Hall</title>

<link rel="stylesheet" href="css/edit-hall.css">

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">

</head>

<body>

<!-- NAVBAR -->

<nav class="main-nav">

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


<!-- PAGE -->

<section class="edit-section">

<center><h1 class="title reveal">Update Hall Details</h1></center>

<div class="edit-container reveal">
<form action="UpdateHallServlet" method="post" enctype="multipart/form-data">

<input type="hidden" name="hallId" value="<%= hallId %>">

<div class="form-group">
<label>Location</label>
<input type="text" name="location" value="<%= location %>">
</div>

<div class="form-group">
<label>Sitting Capacity</label>
<input type="number" name="sitting" value="<%= sitting %>">
</div>

<div class="form-group">
<label>Dining Capacity</label>
<input type="number" name="dining" value="<%= dining %>">
</div>

<div class="form-group">
<label>AC Type</label>
<select name="ac">
<option value="AC">AC</option>
<option value="Non-AC">Non-AC</option>
</select>
</div>

<div class="form-group">
<label>Parking</label>
<select name="parking">
<option value="Parking">Parking</option>
<option value="Non-Parking">Non-Parking</option>
</select>
</div>

<div class="form-group">
<label>Lift</label>
<select name="lift">
<option value="Yes">Yes</option>
<option value="No">No</option>
</select>
</div>

<!-- IMAGE SECTION -->

<h3 class="image-title">Update Hall Images</h3>

<div class="image-grid">

<div class="form-group">
<label>Hall Image</label>
<input type="file" name="hallImage">
</div>

<div class="form-group">
<label>Sitting Image</label>
<input type="file" name="sittingImage">
</div>

<div class="form-group">
<label>Dining Image</label>
<input type="file" name="diningImage">
</div>

<div class="form-group">
<label>Parking Image</label>
<input type="file" name="parkingImage">
</div>

</div>

<button type="submit" class="update-btn">
Update Hall
</button>

</form>
</div>

</section>

<script src="js/edit-hall.js"></script>

</body>
</html>
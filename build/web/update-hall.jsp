<%-- 
    Document   : update-hall
    Created on : 06-Mar-2026, 8:55:48 pm
    Author     : Smiley Raj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Update Hall | JB Hall</title>

<link rel="stylesheet" href="css/update-hall.css">

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">

</head>

<body>

<nav class="owner-nav">

<div class="brand">✦ JB Hall</div>

<div class="links">
<a href="owner-dashboard.jsp">Dashboard</a>
<a href="OwnerHallDetailsServlet">My Halls</a>
<a href="owner-logout.jsp">Logout</a>
</div>

</nav>


<section class="update-container">

<h1 class="title reveal">Update Hall Details</h1>

<div class="form-card reveal">

<form action="UpdateHallServlet" method="post">

<input type="hidden" name="hallId" value="<%= hallId %>">

<label>Location</label>
<input type="text" name="location" value="<%= location %>">

<label>Sitting Capacity</label>
<input type="number" name="sitting" value="<%= sitting %>">

<label>Dining Capacity</label>
<input type="number" name="dining" value="<%= dining %>">

<label>AC</label>
<select name="ac">
<option value="AC">AC</option>
<option value="Non-AC">Non-AC</option>
</select>

<label>Parking</label>
<select name="parking">
<option value="Parking">Parking</option>
<option value="Non-Parking">Non-Parking</option>
</select>

<label>Lift</label>
<select name="lift">
<option value="Yes">Yes</option>
<option value="No">No</option>
</select>

<button type="submit">Update Hall</button>

</form>

</div>

</section>

<script src="js/update-hall.js"></script>

</body>
</html>

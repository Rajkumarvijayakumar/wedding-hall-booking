<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
Integer ownerId = (Integer) session.getAttribute("ownerId");
String ownerName = (String) session.getAttribute("ownerName");

if(ownerId == null){
    response.sendRedirect("owner-login.jsp");
}
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Register Wedding Hall | JB Hall</title>

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/owner-add-hall.css">
</head>
<body>

<nav class="dashboard-nav">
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

<section class="hero-section">
    <div class="hero-content reveal">
        <p class="eyebrow">Owner Panel</p>
        <h1>Register Your <em>Wedding Hall</em></h1>
        <p class="subtitle">
            Your hall will be visible only after admin approval.
        </p>
    </div>
</section>

<section class="form-section">

<div class="form-card reveal">

<!-- ✅ onsubmit added -->
<form action="AddHallServlet" method="post" enctype="multipart/form-data" onsubmit="return validateForm()">

<!-- ✅ error message -->
<p id="errorMsg" style="color:red; margin-bottom:15px;"></p>

<h2 class="section-heading">Owner Details</h2>

<div class="form-group">
    <label>Owner ID</label>
    <input type="text" name="ownerId" value="<%= ownerId %>" readonly>
</div>

<div class="form-group">
    <label>Owner Name</label>
    <input type="text" name="ownerName" value="<%= ownerName %>" readonly>
</div>

<div class="form-group">
    <label>Location</label>
    <input type="text" name="location" id="location" placeholder="Chennai, Tamil Nadu">
</div>

<div class="form-group">
    <label>Sitting Capacity</label>
    <input type="number" name="sittingCapacity" id="sittingCapacity" placeholder="500">
</div>

<div class="form-group">
    <label>Dining Capacity</label>
    <input type="number" name="diningCapacity" id="diningCapacity" placeholder="300">
</div>

<h2 class="section-heading">Facilities</h2>

<div class="form-group">
    <label>Air Conditioning</label>
    <select name="acType">
        <option value="">Select</option>
        <option>AC</option>
        <option>Non-AC</option>
    </select>
</div>

<div class="form-group">
    <label>Parking Facility</label>
    <select name="parkingType">
        <option value="">Select</option>
        <option>Parking</option>
        <option>Non-Parking</option>
    </select>
</div>

<div class="form-group">
    <label>Lift Availability</label>
    <select name="lift">
        <option value="">Select</option>
        <option>Yes</option>
        <option>No</option>
    </select>
</div>
<div class="form-group">
<label>Hall Rent Amount</label>
<input type="number" name="amount" id="amount" placeholder="Enter hall rent amount">
</div>

<h2 class="section-heading">Hall Images</h2>

<div class="form-group">
    <label>Hall Main Image</label>
    <input type="file" name="hallImage" id="hallImage">
</div>

<div class="form-group">
    <label>Sitting Area Image</label>
    <input type="file" name="sittingImage">
</div>

<div class="form-group">
    <label>Dining Area Image</label>
    <input type="file" name="diningImage">
</div>

<div class="form-group">
    <label>Parking Area Image</label>
    <input type="file" name="parkingImage">
</div>

<!-- ❌ onclick remove pannom -->
<button type="submit" class="gold-btn">
Submit for Approval
</button>

</form>

</div>
</section>

<footer class="dashboard-footer">
    © 2026 JB Hall · Premium Wedding Venues
</footer>

<script src="js/owner-add-hall.js"></script>
</body>
</html>
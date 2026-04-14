<%-- 
    Document   : owner-edit-hall
    Created on : 27-Feb-2026, 2:20:40 pm
    Author     : Smiley Raj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Edit Hall | JB Hall</title>

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/owner-edit-hall.css">
</head>
<body>

<nav class="dashboard-nav">
    <div class="brand">✦ JB Hall</div>
    <div class="nav-links">
        <a href="owner-dashboard.jsp">Dashboard</a>
        <a href="ManageHallServlet">Manage Halls</a>
        <a href="#">Logout</a>
    </div>
</nav>

<section class="hero-section">
    <div class="hero-content reveal">
        <p class="eyebrow">Owner Panel</p>
        <h1>Edit Your <em>Wedding Hall</em></h1>
        <p class="subtitle">Update hall information and facilities</p>
    </div>
</section>

<section class="form-section">

<div class="form-card reveal">

<form action="UpdateHallServlet" method="post" enctype="multipart/form-data">

    <input type="hidden" name="hallId" value="1">

    <h2 class="section-heading">Basic Details</h2>

    <div class="form-group">
        <label>Location</label>
        <input type="text" name="location" value="Chennai, Tamil Nadu">
    </div>

    <div class="form-group">
        <label>Sitting Capacity</label>
        <input type="number" name="sittingCapacity" value="500">
    </div>

    <div class="form-group">
        <label>Dining Capacity</label>
        <input type="number" name="diningCapacity" value="300">
    </div>

    <h2 class="section-heading">Facilities</h2>

    <div class="form-group">
        <label>Air Conditioning</label>
        <select name="acType">
            <option selected>AC</option>
            <option>Non-AC</option>
        </select>
    </div>

    <div class="form-group">
        <label>Parking Facility</label>
        <select name="parkingType">
            <option selected>Parking</option>
            <option>Non-Parking</option>
        </select>
    </div>

    <div class="form-group">
        <label>Lift Availability</label>
        <select name="lift">
            <option selected>Yes</option>
            <option>No</option>
        </select>
    </div>

    <h2 class="section-heading">Update Images</h2>

    <div class="image-preview">
        <img src="images/sample-hall.png">
        <img src="images/sample-hall2.png">
        <img src="images/sample-hall3.png">
        <img src="images/sample-hall4.png">
    </div>

    <div class="form-group">
        <label>Replace Hall Image</label>
        <input type="file" name="hallImage">
    </div>

    <div class="form-group">
        <label>Replace Sitting Image</label>
        <input type="file" name="sittingImage">
    </div>

    <div class="form-group">
        <label>Replace Dining Image</label>
        <input type="file" name="diningImage">
    </div>

    <div class="form-group">
        <label>Replace Parking Image</label>
        <input type="file" name="parkingImage">
    </div>

    <button type="submit" class="gold-btn">
        Save Changes
    </button>

</form>

</div>
</section>

<footer class="dashboard-footer">
    © 2026 JB Hall · Premium Wedding Venues
</footer>

<script src="js/owner-edit-hall.js"></script>
</body>
</html>
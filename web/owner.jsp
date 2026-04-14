<%-- 
    Document   : owner
    Created on : 25-Feb-2026, 2:04:35 pm
    Author     : Smiley Raj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Owner Dashboard | JB Hall</title>

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/owner.css">
</head>
<body>

<nav class="owner-nav">
    <div class="brand">✦ JB Hall Owner</div>
    <div class="nav-links">
        <a href="#">Dashboard</a>
        <a href="#">Bookings</a>
        <a href="#">Revenue</a>
        <a href="#">Logout</a>
    </div>
</nav>

<section class="owner-hero">
    <div class="hero-content">
        <p class="eyebrow">Owner Control Panel</p>
        <h1>Welcome, <em>Hall Owner</em></h1>
        <p class="subtitle">Monitor performance, revenue, and bookings with elegance.</p>
    </div>
</section>

<section class="stats-section">
    <div class="stat-card reveal">
        <h3>Total Bookings</h3>
        <div class="stat-number" data-target="248">0</div>
    </div>

    <div class="stat-card reveal">
        <h3>Monthly Revenue</h3>
        <div class="stat-number" data-target="1250000">0</div>
    </div>

    <div class="stat-card reveal">
        <h3>Available Halls</h3>
        <div class="stat-number" data-target="4">0</div>
    </div>
</section>

<section class="management-section">
    <div class="manage-card reveal">
        <h2>Manage Halls</h2>
        <p>Update hall details, pricing and facilities.</p>
        <button class="gold-btn">Edit Halls</button>
    </div>

    <div class="manage-card reveal">
        <h2>View Bookings</h2>
        <p>Track approved and upcoming events.</p>
        <button class="gold-btn">View Bookings</button>
    </div>

    <div class="manage-card reveal">
        <h2>Financial Reports</h2>
        <p>Analyze revenue and payment records.</p>
        <button class="gold-btn">View Reports</button>
    </div>
</section>

<footer class="owner-footer">
    © 2026 JB Hall Owner Panel · Chennai
</footer>

<script src="js/owner.js"></script>
</body>
</html>

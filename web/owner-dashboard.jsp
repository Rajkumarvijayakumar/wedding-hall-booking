<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
Integer totalHalls = (Integer) request.getAttribute("totalHalls");
Integer activeBookings = (Integer) request.getAttribute("activeBookings");
Double revenue = (Double) request.getAttribute("revenue");

if(totalHalls == null) totalHalls = 0;
if(activeBookings == null) activeBookings = 0;
if(revenue == null) revenue = 0.0;

%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Owner Dashboard | JB Hall</title>

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/owner-dashboard.css">
</head>

<body>

<!-- NAVBAR -->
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

<!-- HERO -->
<section class="dashboard-hero">
    <p class="eyebrow">Owner Control Panel</p>
    <h1>Manage Your <em>Wedding Empire</em></h1>
    <p class="subtitle">Control halls, bookings, payments and performance reports in one elegant space.</p>
</section>

<!-- STATS -->
<section class="stats-section">

    <!-- TOTAL HALLS -->
    <div class="stat-card reveal">
        <h3>Total Halls</h3>
        <div class="stat-number" data-target="<%= totalHalls %>">0</div>
    </div>

    <!-- ACTIVE BOOKINGS -->
    <div class="stat-card reveal">
        <h3>Active Bookings</h3>
        <div class="stat-number" data-target="<%= activeBookings %>">0</div>
    </div>

    <!-- REVENUE -->
    <div class="stat-card reveal">
        <h3>Monthly Revenue (₹)</h3>
        <div class="stat-number" data-target="<%= revenue.intValue() %>">0</div>
    </div>

</section>

<!-- MODULES -->
<section class="module-section">

    <div class="module-card reveal">
        <h2>🏛 Manage Halls</h2>
        <ul>
            <li>Add New Hall</li>
            <li>Update Hall Details</li>
            <li>Delete Hall</li>
            <li>Update Pricing & Facilities</li>
        </ul>
        <a href="OwnerHallDetailsServlet">
            <button class="gold-btn">Manage Halls</button>
        </a>
    </div>

    <div class="module-card reveal">
        <h2>📅 Manage Bookings</h2>
        <ul>
            <li>View Booking Requests</li>
            <li>Verify Availability</li>
            <li>Approve / Reject Requests</li>
            <li>Update Booking Status</li>
        </ul>
        <a href="OwnerBookingServlet">
            <button class="gold-btn">View Bookings</button>
        </a>
    </div>

    <div class="module-card reveal">
        <h2>💳 Payment Verification</h2>
        <ul>
            <li>Check Payment Details</li>
            <li>Confirm Transactions</li>
        </ul>
    </div>

    <div class="module-card reveal">
        <h2>📊 Generate Reports</h2>
        <ul>
            <li>Daily Booking Report</li>
            <li>Monthly Revenue Report</li>
            <li>User Report</li>
            <li>Event Report</li>
        </ul>
        <a href="OwnerReportServlet">
            <button class="gold-btn">View Reports</button>
        </a>
    </div>

</section>

<footer class="dashboard-footer">
    © 2026 JB Hall · Owner Panel · Chennai
</footer>

<script src="js/owner-dashboard.js"></script>
</body>
</html>
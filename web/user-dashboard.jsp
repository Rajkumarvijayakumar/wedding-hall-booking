<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnection" %>

<%
int active = 0;
int guests = 0;
int past = 0;

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try {
    con = DBConnection.getConnection();

    // ✅ 1. Active Halls (NOT under maintenance)
    String activeQuery = "SELECT COUNT(*) FROM halls "
                       + "WHERE LOWER(status) != 'maintenance'";
    ps = con.prepareStatement(activeQuery);
    rs = ps.executeQuery();
    if (rs.next()) {
        active = rs.getInt(1);
    }

    rs.close();
    ps.close();

    // ✅ 2. Total Guests
    String guestQuery = "SELECT SUM(guest_count) FROM bookings";
    ps = con.prepareStatement(guestQuery);
    rs = ps.executeQuery();
    if (rs.next()) {
        guests = rs.getInt(1);
        if (rs.wasNull()) guests = 0;
    }

    rs.close();
    ps.close();

    // ✅ 3. Past Events
    String pastQuery = "SELECT COUNT(*) FROM bookings "
                     + "WHERE booking_date < CURDATE()";
    ps = con.prepareStatement(pastQuery);
    rs = ps.executeQuery();
    if (rs.next()) {
        past = rs.getInt(1);
    }

} catch (Exception e) {
    e.printStackTrace();
} finally {
    if (rs != null) rs.close();
    if (ps != null) ps.close();
    if (con != null) con.close();
}
%>
<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>User Dashboard | JB Hall</title>

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/user-dashboard.css">

</head>

<body>

<!-- NAVBAR -->
<nav class="dashboard-nav">
<div class="brand">✦ JB Hall</div>

<div class="nav-links">
<a href="UserHallServlet">Search Hall</a>
<a href="MyBookingsServlet">My Booking</a>
<a href="PaymentHistoryServlet">Payment History</a>
<a href="review.jsp">Review</a>
<a href="UserLogoutServlet">Logout</a>
</div>
</nav>

<!-- HERO -->
<section class="dashboard-hero">
<div class="hero-content">
<p class="eyebrow">Welcome Back</p>
<h1>Your Wedding <em>Planning Space</em></h1>
<p class="subtitle">
Explore halls, manage bookings and celebrate your special day.
</p>
</div>
</section>

<!-- ✅ STATS (CLEAN - NO DUPLICATE) -->
<section class="stats-section">

<div class="stat-card">
<h3>Active Halls</h3>
<h1><%= active %></h1>
</div>

<div class="stat-card">
<h3>Total Guests</h3>
<h1><%= guests %></h1>
</div>

<div class="stat-card">
<h3>Past Events</h3>
<h1><%= past %></h1>
</div>

</section>

<!-- ACTION -->
<section class="action-section">

<div class="action-card">
<h2>Search Hall</h2>
<p>Discover elegant wedding halls for your celebration.</p>
<a href="UserHallServlet" class="gold-btn">Explore Halls</a>
</div>

<div class="action-card">
<h2>My Booking</h2>
<p>Manage your wedding reservations easily.</p>
<a href="MyBookingsServlet" class="gold-btn">View Booking</a>
</div>

<div class="action-card">
<h2>Booking History</h2>
<p>Review your past celebrations.</p>
<a href="BookingHistoryServlet" class="gold-btn">View History</a>
</div>

</section>

<footer class="dashboard-footer">
© 2026 JB Hall · Where Forever Begins · Chennai
</footer>

</body>
</html>
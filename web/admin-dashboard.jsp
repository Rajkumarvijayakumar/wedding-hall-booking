<%-- 
    Document   : admin-dashboard
    Created on : 02-Mar-2026, 9:06:26 am
    Author     : Smiley Raj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
HttpSession adminSession = request.getSession(false);

if(adminSession == null || adminSession.getAttribute("adminId") == null){
    response.sendRedirect("admin-login.jsp");
    return;
}

String adminName = (String) adminSession.getAttribute("adminName");
%>
<%
Integer totalHalls = (Integer) request.getAttribute("totalHalls");
Integer pendingHalls = (Integer) request.getAttribute("pendingHalls");
Integer approvedHalls = (Integer) request.getAttribute("approvedHalls");
Integer maintenanceHalls = (Integer) request.getAttribute("maintenanceHalls");

if(totalHalls == null) totalHalls = 0;
if(pendingHalls == null) pendingHalls = 0;
if(approvedHalls == null) approvedHalls = 0;
if(maintenanceHalls == null) maintenanceHalls = 0;
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard | JB Hall</title>

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/admin-dashboard.css">
</head>
<body>

<nav class="dashboard-nav">
    <div class="brand">✦ JB Hall Admin</div>
 <div class="nav-links">
    <a href="<%= request.getContextPath() %>/adminDashboard">Dashboard</a>
    <a href="<%= request.getContextPath() %>/AdminPendingHallsServlet">Manage Halls</a>
    <a href="<%= request.getContextPath() %>/pendingHalls">Pending</a>
    <a href="<%= request.getContextPath() %>/approvedHalls">Approval</a>
    <a href="<%= request.getContextPath() %>/maintenanceHalls">Maintenance</a>
    <a href="<%= request.getContextPath() %>/history">History</a>
    <a href="AdminLogoutServlet">Logout</a>
</div>
</nav>

<section class="hero-section">
    <div class="hero-content reveal">
        <p class="eyebrow">Administration Panel</p>
        <h1>Control & Monitor <em>Wedding Halls</em></h1>
        <p class="subtitle">
            Review, approve and manage all registered halls.
        </p>
    </div>
</section>

<section class="stats-section">
    <div class="stats-grid">

        <div class="stat-card reveal">
            <h3><%= totalHalls %></h3>
<p>Total Halls</p>
        </div>

        <div class="stat-card reveal">
            <h3><%= pendingHalls %></h3>
<p>Pending Approvals</p>
        </div>

        <div class="stat-card reveal">
          
<h3><%= approvedHalls %></h3>
<p>Approved Halls</p>
        </div>

        <div class="stat-card reveal">
            <h3><%= maintenanceHalls %></h3>
<p>Under Maintenance</p>
        </div>

    </div>
</section>

<section class="approval-section">

<h2 class="section-title reveal">Pending Hall Approvals</h2>

<div class="approval-grid">

    <div class="approval-card reveal">
        <div class="approval-content">
            <h3>Royal Palace</h3>
            <p>Chennai, Tamil Nadu</p>
            <div class="approval-info">
                <span>500 Sitting</span>
                <span>300 Dining</span>
            </div>
        </div>

        <div class="approval-actions">
            <button class="approve-btn">Approve</button>
            <button class="reject-btn">Reject</button>
        </div>
    </div>

</div>

</section>

<footer class="dashboard-footer">
    © 2026 JB Hall · Administration
</footer>

<script src="js/admin-dashboard.js"></script>
</body>
</html>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>

<!DOCTYPE html>
<html>
<head>
    <title>Approved Halls</title>
     <link rel="stylesheet" href="<%= request.getContextPath() %>/css/approved.css">
</head>
<body>
<nav class="dashboard-nav">

<div class="brand">
✦ JB Hall Admin
</div>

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
<div class="container">
    <h1 class="title">Approved Halls</h1>

    <div class="card-container">

    <%
        ArrayList<String[]> halls = (ArrayList<String[]>) request.getAttribute("approvedHalls");

        if (halls != null && !halls.isEmpty()) {
            for (String[] hall : halls) {
    %>

        <div class="card">
            <h2><%= hall[0] %></h2>
            <p>📍 Location: <%= hall[1] %></p>
            <p>👥 Capacity: <%= hall[2] %></p>
        </div>

    <%
            }
        } else {
    %>
        <div class="no-data">
            <p>✅ No Approved Halls</p>
        </div>
    <%
        }
    %>

    </div>
</div>

<script src="approved.js"></script>
</body>
</html>
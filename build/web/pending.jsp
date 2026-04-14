<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>

<!DOCTYPE html>
<html>
<head>
    <title>Pending Approval</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/pendings.css">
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
<div class="container">
    <h1 class="title">Pending Halls</h1>

    <div class="card-container">

    <%
        ArrayList<String[]> halls = (ArrayList<String[]>) request.getAttribute("pendingHalls");

        if (halls != null && !halls.isEmpty()) {
            for (String[] hall : halls) {
    %>

        <div class="card">
            <h2><%= hall[0] != null ? hall[0] : "No Name" %></h2>
            <p>📍 Location: <%= hall[1] != null ? hall[1] : "N/A" %></p>
            <p>👥 Capacity: <%= hall[2] != null ? hall[2] : "0" %></p>
        </div>

    <%
            }
        } else {
    %>

        <div class="no-data">
            <p>🚫 No Pending Halls Found</p>
        </div>

    <%
        }
    %>

    </div>
</div>

<script src="pendings.js"></script>
</body>
</html>
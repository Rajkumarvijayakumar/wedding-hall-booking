<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>

<%
HttpSession adminSession = request.getSession(false);

if(adminSession == null || adminSession.getAttribute("adminId") == null){
response.sendRedirect("admin-login.jsp");
return;
}
%>

<!DOCTYPE html>
<html>
<head>

<title>Hall Approvals | JB Hall Admin</title>

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">

<link rel="stylesheet" href="css/admin-approval.css">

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

<section class="approval-section">

<h1 class="page-title">
Pending Hall Approvals
</h1>

<table class="approval-table">

<thead>

<tr>
<th>Hall ID</th>
<th>Location</th>
<th>Sitting Capacity</th>
<th>Dining Capacity</th>
<th>AC</th>
<th>Parking</th>
<th>Lift</th>
<th>Action</th>
</tr>

</thead>

<tbody>

<%

ArrayList<String[]> halls =
(ArrayList<String[]>) request.getAttribute("pendingHalls");

if(halls != null && !halls.isEmpty()){

for(String[] hall : halls){

%>

<tr>

<td><%= hall[0] %></td>
<td><%= hall[1] %></td>
<td><%= hall[2] %></td>
<td><%= hall[3] %></td>
<td><%= hall[4] %></td>
<td><%= hall[5] %></td>
<td><%= hall[6] %></td>

<td>

<form action="ApproveHallServlet" method="post" style="display:inline;">
<input type="hidden" name="hallId" value="<%= hall[0] %>">
<button class="approve-btn">Approve</button>
</form>

<form action="RejectHallServlet" method="post" style="display:inline;">
<input type="hidden" name="hallId" value="<%= hall[0] %>">
<button class="reject-btn">Reject</button>
</form>

</td>

</tr>

<%
}

}else{
%>

<tr>
<td colspan="8" style="text-align:center;">
No pending halls available
</td>
</tr>

<%
}
%>

</tbody>

</table>

</section>

<footer class="admin-footer">
© 2026 JB Hall · Administration
</footer>

</body>
</html>
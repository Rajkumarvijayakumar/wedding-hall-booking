<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
Object idObj = request.getAttribute("bookingId");
Object funcObj = request.getAttribute("function");
Object totalObj = request.getAttribute("total");
Object advanceObj = request.getAttribute("advance");
Object balanceObj = request.getAttribute("balance");

// ✅ NULL SAFE
String id = (idObj != null) ? idObj.toString() : "0";
String function = (funcObj != null) ? funcObj.toString() : "N/A";

double total = (totalObj != null) ? (Double) totalObj : 0;
double advance = (advanceObj != null) ? (Double) advanceObj : 0;
double balance = (balanceObj != null) ? (Double) balanceObj : 0;
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Balance Payment</title>
<link rel="stylesheet" href="css/payment-balance.css">
</head>

<body>
<!-- 🔥 NAVBAR -->
<nav class="dashboard-nav">
<div class="brand">✦ JB Hall</div>

<div class="nav-links">
     <a href="DashboardServlet">Dashboard</a>
<a href="UserHallServlet">Search Hall</a>
<a href="MyBookingsServlet">My Booking</a>
<a href="PaymentHistoryServlet">Payment History</a>
<a href="review.jsp">Review</a>
<a href="UserLogoutServlet">Logout</a>
</div>
</nav>
<div class="card">

<h2>Balance Payment</h2>

<p><b>Function:</b> <%= function %></p>
<p><b>Total:</b> ₹<%= total %></p>
<p><b>Advance:</b> ₹<%= advance %></p>
<p class="balance"><b>Balance:</b> ₹<%= balance %></p>

<form action="BalancePaymentServlet" method="post">

<input type="hidden" name="bookingId" value="<%= id %>">
<input type="hidden" name="amount" value="<%= balance %>">
<input type="hidden" name="type" value="FULL">

<button type="submit">
    Pay ₹<%= balance %>
</button>

</form>

</div>

</body>
</html>
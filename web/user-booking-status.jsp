<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.ResultSet"%>

<%
ResultSet b = (ResultSet) request.getAttribute("booking");

String status = "PENDING";
String payment = "LOCKED";
String userName = "";

if(b != null){
    status = b.getString("status");
    userName = b.getString("user_name");

    if("APPROVED".equals(status)){
        payment = "OPEN";
    }
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Booking Status</title>

   <link rel="stylesheet" href="<%= request.getContextPath() %>/css/status.css">
<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond&family=Jost&display=swap" rel="stylesheet">

</head>

<body>

<!-- ✅ NAVBAR -->
<nav class="dashboard-nav">
<div class="brand">✦ JB Hall</div>

<div class="nav-links">
     <a href="DashboardServlet">Dashboard</a>
<a href="UserHallServlet">Search Hall</a>
<a href="MyBookingsServlet">My Booking</a>
<a href="PaymentHistoryServlet">Payment History</a>
<a href="ReviewServlet">Review</a>
<a href="UserLogoutServlet">Logout</a>
</div>
</nav>


</button>

<div class="bg"></div>

<div class="card">

<div class="icon">
<%= status.equals("APPROVED") ? "✅" : "⏳" %>
</div>

<h1>Booking Request</h1>

<p class="sub">
Your request is currently 
<span class="highlight"><%=status%></span><br>
Waiting for owner approval
</p>

<div class="box">

<p>Status: <b><%=status%></b></p>

<p>
Payment:
<b class="<%=payment.equals("OPEN") ? "green" : "red"%>">
<%=payment%>
</b>
</p>

</div>

<% if(payment.equals("OPEN")){ %>

<a href="PaymentPageServlet?userName=<%=userName%>" class="btn">
Proceed to Payment
</a>

<% } %>

</div>

</body>
</html>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>

<%
ArrayList<String[]> payments =
(ArrayList<String[]>) request.getAttribute("payments");

String userName = (String) session.getAttribute("userName");
%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Payment History | JB Hall</title>

<link rel="stylesheet" href="css/payment-history.css">
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
</head>

<body>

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

<section class="payment-section">

<h1 class="title">Payment History</h1>

<div class="table-box">

<table class="payment-table">

<thead>
<tr>
<th>Function</th>
<th>Total Amount</th>
<th>Advance Paid</th>
<th>Balance</th>
<th>Paid Date</th>
<th>Action</th>
</tr>
</thead>

<tbody>

<%
if(payments != null && !payments.isEmpty()){

for(String[] p : payments){

String total = (p[1] != null) ? p[1] : "0";
String advance = (p[2] != null) ? p[2] : "0";
String balance = (p[3] != null) ? p[3] : "0";

double bal = 0;
try{
    bal = Double.parseDouble(balance);
}catch(Exception e){
    bal = 0;
}
%>

<tr class="reveal">

<td><%= p[0] %></td>
<td>₹<%= total %></td>
<td>₹<%= advance %></td>
<td>₹<%= balance %></td>
<td><%= p[4] %></td>

<td>

<%
if(bal == 0){
%>

    <!-- ✅ FULL PAID -->
    <span style="color:green;font-weight:600;">Paid ✅</span>

<%
}else{
%>

    <!-- ✅ STILL BALANCE -->
    <button class="pay-btn"
            data-id="<%= p[5] %>"
            data-balance="<%= balance %>">
        Pay ₹<%= balance %>
    </button>

<%
}
%>

</td>

</tr>

<%
}
}else{
%>

<tr>
<td colspan="6" class="no-data">No Payment History</td>
</tr>

<%
}
%>

</tbody>

</table>

</div>

</section>

<script src="js/payment-history.js"></script>

</body>
</html>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
Integer bookingId = (Integer) request.getAttribute("bookingId");
Double total = (Double) request.getAttribute("total");

if(bookingId == null) bookingId = 0;
if(total == null) total = 0.0;
%>

<!DOCTYPE html>
<html>
<head>
<title>Payment</title>

<link rel="stylesheet" href="${pageContext.request.contextPath}/css/payment.css">
<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond&family=Jost&display=swap" rel="stylesheet">

</head>

<body>

<div class="bg"></div>

<div class="card">

<div class="icon">💳</div>

<h1>Complete Payment</h1>

<p class="sub">Secure your booking by making payment</p>

<div class="amount-box">
    <h3>Total Amount</h3>
    <p class="amount">₹<%=total%></p>
</div>

<form action="PaymentServlet" method="post">

    <input type="hidden" name="bookingId" value="<%=request.getAttribute("bookingId")%>">

    <input type="number" name="amount" placeholder="Enter amount" required>

    <div class="btn-group">
    <button type="submit" name="type" value="ADVANCE" class="btn gold">Pay Advance</button>
    <button type="submit" name="type" value="FULL" class="btn dark">Pay Full</button>
</div>

</form>

</div>

<script src="${pageContext.request.contextPath}/js/payment.js"></script>

</body>
</html>
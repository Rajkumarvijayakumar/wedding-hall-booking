<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
String id = String.valueOf(request.getAttribute("bookingId"));
String function = String.valueOf(request.getAttribute("function"));
double total = (Double) request.getAttribute("total");
double advance = (Double) request.getAttribute("advance");
double balance = (Double) request.getAttribute("balance");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Payment</title>

<style>
body{
    font-family:Poppins;
    background:#0f0f0f;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
     margin-top:80px;
}

.card{
    background:#1c1c1c;
    padding:40px;
    border-radius:15px;
    width:350px;
    text-align:center;
    color:#fff;
}

h2{margin-bottom:20px;}

p{margin:10px 0;font-size:16px;}

.balance{
    font-size:22px;
    color:#00ffae;
    font-weight:bold;
}

button{
    margin-top:20px;
    width:100%;
    padding:12px;
    border:none;
    background:#00c853;
    color:white;
    font-size:16px;
    border-radius:8px;
    cursor:pointer;
}
</style>

</head>

<body>
<nav style="position:fixed;top:0;width:100%;background:#000;padding:15px 40px;display:flex;justify-content:space-between;align-items:center;z-user-dashboard:1000;">

    <div style="color:#fff;font-size:20px;font-weight:600;">
        JB Hall
    </div>

    <div>
        <a href="user-dashboard.jsp" style="color:#fff;margin-right:20px;text-decoration:none;">Home</a>
        <a href="MyBookingsServlet" style="color:#fff;margin-right:20px;text-decoration:none;">My Booking</a>
        <a href="BookingHistoryServlet" style="color:#fff;text-decoration:none;">History</a>
    </div>

</nav>
<div class="card">

<h2>Complete Payment</h2>

<p><b>Function:</b> <%= function %></p>
<p><b>Total:</b> ₹<%= total %></p>
<p><b>Advance Paid:</b> ₹<%= advance %></p>
<p class="balance"><b>Balance:</b> ₹<%= balance %></p>

<form action="PaymentServlet" method="post">

    <!-- 🔥 IMPORTANT -->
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
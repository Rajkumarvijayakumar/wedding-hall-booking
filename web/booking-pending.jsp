<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Booking Pending | JB Hall</title>

<link rel="stylesheet" href="css/pending.css">
<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@400;600&family=Jost:wght@300;400&display=swap" rel="stylesheet">

</head>
<body>
<body>

<!-- ✅ NAVBAR START -->
<nav style="position:fixed;top:0;width:100%;background:#000;padding:15px 40px;display:flex;justify-content:space-between;align-items:center;z-index:1000;">

    <div style="color:#fff;font-size:20px;font-weight:600;">
        JB Hall
    </div>

    <div>
        <a href="user-dashboard.jsp" style="color:#fff;margin-right:20px;text-decoration:none;">Home</a>
        <a href="MyBookingsServlet" style="color:#fff;margin-right:20px;text-decoration:none;">My Booking</a>
        <a href="BookingHistoryServlet" style="color:#fff;text-decoration:none;">History</a>
    </div>

</nav>
<!-- ✅ NAVBAR END -->
<div class="pending-wrapper">

    <!-- Background -->
    <div class="bg-overlay"></div>

    <!-- Card -->
    <div class="pending-card">

        <div class="icon">⏳</div>

        <h1>Booking Request Sent</h1>

        <p class="subtitle">
            Your request is currently <span>Pending</span><br>
            Waiting for owner approval
        </p>

        <div class="status-box">
            <p>Status: <b>Pending</b></p>
            <p>Payment: <b>Locked</b></p>
        </div>

        <p class="note">
            You will be notified once the owner approves your booking.
        </p>

        <a href="user-dashboard.jsp" class="btn-home">Back to Home</a>

    </div>

</div>

<script src="js/pending.js"></script>

</body>
</html>
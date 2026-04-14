<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Review Success | JB Hall</title>

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">

<!-- External CSS -->
<link rel="stylesheet" href="css/review-success.css">

</head>

<body>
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

<div class="center-box">

    <div class="success-card">
        <div class="success-icon">✔</div>
        <h2>Review Submitted Successfully!</h2>
        <p class="success-text">
            Thank you for sharing your experience. Your feedback helps others choose better halls.
        </p>

        <a href="DashboardServlet" class="home-btn">Go to Dashboard</a>
    </div>

</div>

</body>
</html>
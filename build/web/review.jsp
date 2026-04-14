<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Review | JB Hall</title>

<link rel="stylesheet" href="css/review.css">

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

</head>

<body>

<!-- NAVBAR -->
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

<div class="container">

    <div class="card">

        <h2>Give Your Review ⭐</h2>

        <form action="ReviewServlet" method="post">

            <!-- ⭐ Star Rating -->
            <div class="stars">

                <!-- 🔥 REQUIRED ADDED HERE -->
                <input type="radio" name="rating" value="5" id="star5" required>
                <label for="star5">★</label>

                <input type="radio" name="rating" value="4" id="star4">
                <label for="star4">★</label>

                <input type="radio" name="rating" value="3" id="star3">
                <label for="star3">★</label>

                <input type="radio" name="rating" value="2" id="star2">
                <label for="star2">★</label>

                <input type="radio" name="rating" value="1" id="star1">
                <label for="star1">★</label>

            </div>

            <!-- COMMENT -->
            <textarea name="comment" placeholder="Write your experience..." required></textarea>

            <!-- SUBMIT -->
            <button type="submit">Submit Review</button>

        </form>

    </div>

</div>

<script src="js/review.js"></script>

</body>
</html>
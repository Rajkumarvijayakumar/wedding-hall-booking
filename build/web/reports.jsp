<%-- 
    Document   : reports
    Created on : 25-Mar-2026, 8:57:51 am
    Author     : Smiley Raj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>
<%
ArrayList<String[]> reviews = (ArrayList<String[]>) request.getAttribute("reviews");
%>

<!DOCTYPE html>
<html>
<head>
<title>Reports</title>

<style>
/* ROOT COLORS FIX (IMPORTANT) */
:root{
  --deep:#1a1a1a;
  --gold:#d4af37;
  --ivory:#fdf8f2;
  --blush:#e8b4b8;
  --font-display:'Playfair Display', serif;
}

/* BODY */
body {
    font-family: 'Segoe UI', sans-serif;
    background: #f5f5f5;
    margin:0;
}

/* NAVBAR */
.dashboard-nav{
  display:flex;
  justify-content:space-between;
  align-items:center;
  padding:15px 50px;
  background:linear-gradient(135deg,#1a1a1a,#3b1f0b);
  color:white;
  position:sticky;
  top:0;
}

.brand{
  font-size:22px;
  font-weight:bold;
}

.nav-links a{
  margin-left:25px;
  color:rgba(255,255,255,0.8);
  text-decoration:none;
  transition:0.3s;
  font-size:14px;
}

.nav-links a:hover{
  color:gold;
}

/* TITLE */
h2 {
    text-align: center;
    margin: 30px 0;
}

/* CONTAINER */
.container {
    width: 60%;
    margin: auto;
}

/* CARD */
.card {
    background: white;
    padding: 15px 20px;
    margin-bottom: 20px;
    border-radius: 12px;
    box-shadow: 0px 4px 12px rgba(0,0,0,0.08);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-3px);
}

/* USER NAME */
.user {
    font-weight: 600;
    font-size: 18px;
}

/* STARS */
.stars {
    color: gold;
    margin: 5px 0;
    font-size:18px;
}

/* REVIEW TEXT */
.review {
    color: #555;
    font-size:14px;
}

/* EMPTY MESSAGE */
p {
    font-size:16px;
    color:#888;
}
</style>

</head>
<body>
<nav class="dashboard-nav">
    <div class="brand">✦ JB Hall</div>
    <div class="nav-links">
        <a href="OwnerDashboardServlet">Dashboard</a>
        <a href="owner-add-hall.jsp">Register Halls</a>
        <a href="OwnerHallDetailsServlet">Manage Halls</a>
        <a href="OwnerBookingServlet">Bookings</a>
        <a href="ReportsServlet">Review</a>
        <a href="OwnerLogoutServlet">Logout</a>
    </div>
</nav>
<h2>⭐ User Reviews</h2>

<div class="container">

<%
if (reviews != null && reviews.size() > 0) {
    for (String[] r : reviews) {
%>

<div class="card">
    <div class="user">👤 <%= r[0] %></div>

    <div class="stars">
        <%
            int stars = Integer.parseInt(r[1]);
            for(int i=1; i<=5; i++){
                if(i <= stars){
                    out.print("★");
                } else {
                    out.print("☆");
                }
            }
        %>
    </div>

    <div class="review">💬 <%= r[2] %></div>
</div>

<%
    }
} else {
%>
    <p style="text-align:center;">No reviews yet 😔</p>
<%
}
%>

</div>

</body>
</html>
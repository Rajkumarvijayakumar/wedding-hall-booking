<%-- 
    Document   : owner-login
    Created on : 25-Feb-2026, 2:25:14 pm
    Author     : Smiley Raj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Owner Login | Sanju Hall</title>

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/owner-login.css">
</head>
<body>

<div class="login-wrapper">

    <!-- LEFT SIDE -->
    <div class="login-left">
        <div class="overlay"></div>
        <div class="left-content">
            <p class="eyebrow">Hall Owner Access</p>
            <h1>Manage Your<br><em>Royal Venue</em></h1>
            <p class="subtitle">
                Access your dashboard to monitor bookings, revenue, and hall performance with elegance.
            </p>
        </div>
    </div>

    <!-- RIGHT SIDE -->
    <div class="login-right">
        <div class="login-card">

            <div class="brand">✦ JB Hall</div>
            <h2 class="login-title">Owner Login</h2>

            <form action="OwnerLoginServlet" method="post">

                <div class="form-group">
                    <label>Email ID</label>
                    <input type="email" name="email" placeholder="owner@jbhall.com">
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" placeholder="Enter password">
                </div>

                <button type="submit" class="login-btn" id="loginBtn">
                    <span class="btn-text">Login</span>
                </button>
                <div style="padding-top: 30px;">
                <center> <a class="register" href="owner-register.jsp">Register</a></center>
                </div>
            </form>

            <div class="login-footer">
                © 2026 JB Hall Owner Panel · Chennai
            </div>

        </div>
    </div>

</div>

<script src="js/owner-login.js"></script>
</body>
</html>

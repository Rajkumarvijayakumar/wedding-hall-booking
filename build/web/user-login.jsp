<%-- 
    Document   : user-login
    Created on : 25-Feb-2026, 2:48:10 pm
    Author     : Smiley Raj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Login | Sanju Hall</title>

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/user-login.css">
</head>
<body>

<div class="login-wrapper">

    <!-- LEFT SIDE -->
    <div class="login-left">
        <div class="overlay"></div>
        <div class="left-content">
            <p class="eyebrow">Couple Login</p>
            <h1>Welcome Back<br><em>Sweet Hearts 😊 💕</em></h1>
<!--            <p class="subtitle">
                Access your wedding dashboard to manage bookings, explore venues, and plan your dream celebration.
            </p>-->
        </div>
    </div>

    <!-- RIGHT SIDE -->
    <div class="login-right">
        <div class="login-card">

            <div class="brand">✦ Sanju Hall</div>
            <h2 class="login-title">User Login</h2>

            <form action="UserLoginServlet" method="post">

                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" placeholder="your@email.com">
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" placeholder="Enter password">
                </div>

                <button type="submit" class="login-btn" id="loginBtn">
                    <span class="btn-text">Login</span>
                </button>
                <div style="padding: 30px">
                            <center>
                                <a class="user-register" href="user-register.jsp">Register</a>
                    </center></div>
            </form>

            <div class="login-footer">
                © 2026 Sanju Hall · Cuddalore
            </div>

        </div>
    </div>

</div>

<script src="js/user-login.js"></script>
</body>
</html>
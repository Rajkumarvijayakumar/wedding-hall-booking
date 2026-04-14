<%-- 
    Document   : user-register
    Created on : 25-Feb-2026, 2:54:51 pm
    Author     : Smiley Raj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>User Registration | JB Hall</title>

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/user-register.css">
</head>
<body>

<div class="register-wrapper">

    <!-- LEFT SIDE -->
    <div class="register-left">
        <div class="overlay"></div>
        <div class="left-content">
            <p class="eyebrow">Create Your Wedding Account</p>
            <h1>Magizhchiyin 😊<br><em>Thirumana Vaasal💖 </em></h1>
<!--            <p class="subtitle">
                Sirappana Naalukku, Sirandha Idam
            </p>-->
        </div>
    </div>

    <!-- RIGHT SIDE -->
    <div class="register-right">
        <div class="register-card">

            <div class="brand">✦ JB Hall</div>
            <h2 class="register-title">User Registration</h2>

            <form action="UserRegisterServlet" method="post">

    <div class="form-group">
        <label>Full Name</label>
        <input 
            type="text" 
            name="fullName"
            placeholder="Enter your name"
            required
        >
    </div>

    <div class="form-group">
        <label>Email Address</label>
        <input 
            type="email" 
            name="email"
            placeholder="your@email.com"
            required
        >
    </div>

    <div class="form-group">
        <label>Phone Number</label>
        <input 
            type="tel" 
            name="phone"
            placeholder="+91 XXXXX XXXXX"
            required
        >
    </div>

    <div class="form-group">
        <label>Password</label>
        <input 
            type="password" 
            name="password"
            placeholder="Create password"
            required
        >
    </div>

    <button type="submit" class="register-btn" id="registerBtn">
        <span class="btn-text">Create Account</span>
    </button>

    <div style="padding: 30px">
        <center>
            <a class="user-login" href="user-login.jsp">Login</a>
        </center>
    </div>

</form>

            <div class="register-footer">
                © 2026 JB Hall · Where Forever Begins · Chennai
            </div>

        </div>
    </div>

</div>

<script src="js/user-register.js"></script>
</body>
</html>
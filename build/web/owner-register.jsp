<%-- 
    Document   : owner-register
    Created on : 25-Feb-2026, 2:19:33 pm
    Author     : Smiley Raj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Owner Registration | JB Hall</title>

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/owner-register.css">
</head>
<body>

<div class="register-wrapper">

    <!-- LEFT SIDE -->
    <div class="register-left">
        <div class="overlay"></div>
        <div class="left-content">
            <p class="eyebrow">Become a Partner</p>
            <h1>Register Your<br><em>Premium Hall</em></h1>
            <p class="subtitle">
                Join JB Hall and showcase your venue to thousands of couples planning their perfect wedding.
            </p>
        </div>
    </div>

    <!-- RIGHT SIDE -->
    <div class="register-right">
        <div class="register-card">

            <div class="brand">✦ JB Hall</div>
            <h2 class="register-title">Owner Registration</h2>

            <form   action="OwnerRegisterServlet" method="post">

                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="fullName" placeholder="Enter your name">
                </div>

                <div class="form-group">
                    <label>Email ID</label>
                    <input type="email" name="email" placeholder="Enter your email">
                </div>

                <div class="form-group">
                    <label>Phone Number</label>
                    <input type="tel" name="phone" placeholder="+91 XXXXX XXXXX">
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <input type="text" name="password" placeholder="Enter your password">
                </div>

                <button type="submit" class="register-btn" id="registerBtn">
                    <span class="btn-text">Submit Registration</span>
                </button>
                <div style="padding: 20px">
                    <center><a class="owner"href="owner-login.jsp">Login</a></div></center>  </div> 
            </form>

        </div>
    </div>

</div>

<script src="js/owner-register.js"></script>
</body>
</html>

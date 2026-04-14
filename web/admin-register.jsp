<%-- 
    Document   : admin-register
    Created on : 02-Mar-2026, 9:14:08 am
    Author     : Smiley Raj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Registration | JB Hall</title>

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">
<link rel="stylesheet" href="css/admin-register.css">
</head>
<body>

<div class="register-wrapper">

    <!-- LEFT PANEL -->
    <div class="register-left">
        <div class="overlay"></div>
        <div class="left-content reveal">
            <p class="eyebrow">Administration Access</p>
            <h1>Create Admin <em>Account</em></h1>
            <p class="subtitle">
                Register a new administrator to manage wedding halls and approvals.
            </p>
        </div>
    </div>

    <!-- RIGHT PANEL -->
    <div class="register-right">

        <div class="register-card reveal">

            <div class="brand">✦ JB Hall</div>
            <h2 class="register-title">Admin Registration</h2>

            <form action="AdminRegisterServlet" method="post">

                <div class="form-group">
                    <label>Full Name</label>
                    <input type="text" name="fullName" placeholder="Enter admin name">
                </div>

                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="email" placeholder="admin@email.com">
                </div>

                <div class="form-group">
                    <label>Username</label>
                    <input type="text" name="username" placeholder="Create username">
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" placeholder="Create password">
                </div>

                <button type="submit" class="register-btn">
                    Register Admin
                </button>

                <div class="login-link">
                    <a href="admin-login.jsp">Already have an account? Login</a>
                </div>

            </form>

        </div>
    </div>

</div>

<script src="js/admin-register.js"></script>
</body>
</html>
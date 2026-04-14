<%-- 
    Document   : login
    Created on : 25-Feb-2026, 10:46:51 am
    Author     : Smiley Raj
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
if(session.getAttribute("adminId") != null){
    response.sendRedirect("admin-dashboard.jsp");
    return;
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Login | JB Hall</title>

<link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:wght@300;400;600&family=Jost:wght@300;400;500&display=swap" rel="stylesheet">

<link rel="stylesheet" href="css/admin-login.css">
</head>
<body>

<div class="login-wrapper">

    <div class="login-left">
        <div class="overlay"></div>
        <div class="left-content">
            <p class="eyebrow">Administration Panel</p>
            <h1>Welcome Back<br><em>Administrator</em></h1>
            <p class="subtitle">
                Manage bookings, halls, reports and system settings with elegance and control.
            </p>
        </div>
    </div>

    <div class="login-right">
        <div class="login-card">

            <div class="brand">
                ✦ JB Hall
            </div>

            <h2 class="login-title">Admin Login</h2>

            <form action="AdminLoginServlet" method="post">

                <div class="form-group">
                    <label>Email Address</label>
                    <input type="email" name="username" placeholder="admin@jbhall.com">
                </div>

                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" placeholder="Enter password">
                </div>

                <button type="submit" class="login-btn" id="loginBtn">
                    <span class="btn-text">Login to Dashboard</span>
                </button>
                <a class="" href="admin-register.jsp">Register</a>
            </form>

            <div class="login-footer">
                © 2026 JB Hall · Chennai
            </div>

        </div>
    </div>

</div>

<script src="js/admin-login.js"></script>
</body>
</html>
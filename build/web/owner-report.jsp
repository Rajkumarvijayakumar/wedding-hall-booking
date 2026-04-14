<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.ArrayList"%>

<%
Integer events = (Integer) request.getAttribute("events");
Double revenue = (Double) request.getAttribute("revenue");
Double balance = (Double) request.getAttribute("balance");

ArrayList<String[]> list = (ArrayList<String[]>) request.getAttribute("list");

if(events == null) events = 0;
if(revenue == null) revenue = 0.0;
if(balance == null) balance = 0.0;
%>

<!DOCTYPE html>
<html>
<head>
<title>Owner Reports</title>

<style>
body{margin:0;font-family:sans-serif;background:#f4f4f4;}
.nav{background:#1a1a1a;color:white;padding:15px 40px;display:flex;justify-content:space-between;}

.dashboard{display:flex;justify-content:center;gap:20px;margin:40px;}

.card{
  background:white;padding:20px;border-radius:12px;width:220px;
  text-align:center;box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

.table{width:75%;margin:auto;background:white;padding:20px;border-radius:10px;}

table{width:100%;border-collapse:collapse;}
th,td{padding:10px;border-bottom:1px solid #ddd;text-align:center;}
</style>

</head>

<body>

<div class="nav">
  <div>JB Hall Reports</div>
  <div><a href="owner-dashboard.jsp" style="color:white;">Dashboard</a></div>
</div>

<!-- CARDS -->
<div class="dashboard">

<div class="card">
<h3>Total Events</h3>
<h1><%= events %></h1>
</div>

<div class="card">
<h3>Monthly Revenue</h3>
<h1>₹ <%= revenue %></h1>
</div>

<div class="card">
<h3>Total Balance</h3>
<h1>₹ <%= balance %></h1>
</div>

</div>

<!-- TABLE -->
<div class="table">
<h3>Event-wise Income</h3>

<table>
<tr>
<tr>
<th>Name</th>
<th>Mobile</th>   <!-- moved -->
<th>Date</th>
<th>Total</th>
<th>Advance</th>
<th>Balance</th>
</tr>

<%
if(list != null && list.size() > 0){
    for(String[] r : list){
%>

<tr>
<td><%= r[0] %></td>  <!-- name -->
<td><%= r[1] %></td>  <!-- mobile -->
<td><%= r[2] %></td>  <!-- date -->
<td>₹ <%= r[3] %></td>
<td>₹ <%= r[4] %></td>
<td style="color:red;">₹ <%= r[5] %></td>
</tr>

<%
    }
}else{
%>
<tr>
<td colspan="5">No Data Available</td>
</tr>
<%
}
%>

</table>
</div>

</body>
</html>
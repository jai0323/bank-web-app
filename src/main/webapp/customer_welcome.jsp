<%@page import="com.banking.beans.User"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.1/dist/css/bootstrap.min.css">
<script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.1/dist/js/bootstrap.bundle.min.js"></script>
<title>Customer Dashboard</title>

<style>
.carousel-inner img {
    width: 100%;
    height: 400px;
    object-fit: cover;
}

.feature-card {
    background: linear-gradient(135deg, #006FFF 0%, #1FB3FF 100%);
    color: white;
    border-radius: 15px;
    padding: 25px 20px;
    transition: transform 0.3s, box-shadow 0.3s;
    cursor: pointer;
    text-align: center;
}
.feature-card:hover {
    transform: translateY(-8px);
    box-shadow: 0 12px 25px rgba(0,0,0,0.2);
}
.feature-icon {
    width: 60px;
    height: 60px;
    margin-bottom: 15px;
    fill: #fff;
}
.feature-title {
    font-size: 1.3rem;
    font-weight: 600;
    margin-bottom: 8px;
}
.feature-desc {
    font-size: 0.95rem;
    color: rgba(255,255,255,0.85);
}
</style>
</head>
<body>

<%
User customer=(User)session.getAttribute("user");
%>

<!-- Navbar -->
<nav class="navbar navbar-expand-sm bg-primary navbar-dark">
   <a class="navbar-brand" href="#">
    <img src="images/bank_logo.png" alt="Logo" style="width:50px;">
   </a>
   <h3><a class="navbar-brand" href="#">FAST MONEY</a></h3>
   <a href="MainController?task=myAccountDetails" class="text-light ml-auto">
    <h5>Customer</h5>
   </a>
</nav>

<nav class="navbar navbar-expand-sm bg-primary">
  <ul class="navbar-nav ml-3">
    <li class="nav-item"><a class="nav-link text-white" href="customer_welcome.jsp">Home</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=transferPage">Pay</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=myAccountDetails">Account</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=changepassword">Change Password</a></li>
  </ul>
  <a href="MainController?task=logout_user" class="btn btn-warning text-dark ml-auto">Logout</a>
</nav>

<!-- Alert Message -->
<% String message=(String)request.getAttribute("message"); 
if(message!=null && message.length()!=0){ %>
<div class="col-sm-12 mt-3 text-center">
  <div class="alert alert-info alert-dismissible fade show" style="width:50%; margin-left:25%;">
    <button type="button" class="close" data-dismiss="alert">&times;</button>
    <strong><%=message %></strong>
  </div>
</div>
<% } %>

<!-- Carousel -->
<div id="demo" class="carousel slide" data-ride="carousel" data-interval="3000">
  <ul class="carousel-indicators">
    <li data-target="#demo" data-slide-to="0" class="active"></li>
    <li data-target="#demo" data-slide-to="1"></li>
  </ul>
  <div class="carousel-inner">
    <div class="carousel-item active">
      <img src="images/1.png" alt="poster_1">
    </div>
    <div class="carousel-item">
      <img src="images/2.png" alt="poster_2">
    </div>
  </div>
  <a class="carousel-control-prev" href="#demo" data-slide="prev">
    <span class="carousel-control-prev-icon"></span>
  </a>
  <a class="carousel-control-next" href="#demo" data-slide="next">
    <span class="carousel-control-next-icon"></span>
  </a>
</div>

<!-- Features Section -->
<div class="container mt-4">
  <div class="row text-center">

    <!-- Transfer -->
    <div class="col-sm-3 mb-4">
      <a href="MainController?task=transferPage" style="text-decoration:none;">
        <div class="feature-card">
          <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
            <path d="M12 1L3 5v6c0 5.25 3.5 9.75 9 11 5.5-1.25 9-5.75 9-11V5l-9-4zm0 2.18l7 3.11v5.71c0 4.52-3 8.65-7 9.91-4-1.26-7-5.39-7-9.91V6.29l7-3.11zM11 9h2v6h-2zm0 8h2v2h-2z"/>
          </svg>
          <div class="feature-title">Transfer</div>
          <div class="feature-desc">Pay to another account</div>
        </div>
      </a>
    </div>

    <!-- Passbook -->
    <div class="col-sm-3 mb-4">
      <a href="MainController?task=passbook" style="text-decoration:none;">
        <div class="feature-card">
          <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
            <path d="M4 4h16v16H4V4zm2 2v12h12V6H6z"/>
            <path d="M8 8h8v2H8zm0 4h8v2H8z"/>
          </svg>
          <div class="feature-title">Passbook</div>
          <div class="feature-desc">View all transactions</div>
        </div>
      </a>
    </div>

    <!-- Daily Report -->
    <div class="col-sm-3 mb-4">
      <a href="MainController?task=daily_report" style="text-decoration:none;">
        <div class="feature-card">
          <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
            <path d="M3 3h18v2H3zm0 4h18v14H3z"/>
          </svg>
          <div class="feature-title">Daily Report</div>
          <div class="feature-desc">Check today's activity</div>
        </div>
      </a>
    </div>

    <!-- Query Report -->
    <div class="col-sm-3 mb-4">
      <a href="MainController?task=query_report" style="text-decoration:none;">
        <div class="feature-card">
          <svg class="feature-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
            <path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 15h-2v-2h2v2zm0-4h-2V7h2v6z"/>
          </svg>
          <div class="feature-title">Query Report</div>
          <div class="feature-desc">View & manage queries</div>
        </div>
      </a>
    </div>

  </div>
</div>

</body>
</html>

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

<title>Fund Transfer</title>

<style>
body {
    background: #f2f7fb;
}

/* Navbar customization */
.navbar-brand h3 {
    margin: 0;
}
.navbar-nav .nav-link {
    font-weight: 500;
}

/* Card */
.transfer-card {
    background: linear-gradient(135deg, #006FFF 0%, #1FB3FF 100%);
    color: white;
    border-radius: 15px;
    padding: 30px;
    box-shadow: 0 12px 25px rgba(0,0,0,0.15);
    transition: transform 0.3s, box-shadow 0.3s;
}
.transfer-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 18px 35px rgba(0,0,0,0.25);
}

/* Form inputs */
.form-control {
    border-radius: 8px;
}
.form-control:focus {
    border-color: #2575fc;
    box-shadow: 0 0 8px rgba(37,117,252,0.3);
}

/* Button */
.btn-transfer {
    background: #ffcc00;
    color: #1e3c72;
    font-weight: 600;
    border-radius: 8px;
    transition: all 0.3s;
}
.btn-transfer:hover {
    background: #e6b800;
    color: #0d254d;
    transform: translateY(-2px);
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
   <h3><a class="navbar-brand text-white" href="customer_welcome.jsp">FAST MONEY</a></h3>
   <a href="MainController?task=myAccountDetails" class="text-light ml-auto">
      <h5>Customer</h5>
   </a>
</nav>

<nav class="navbar navbar-expand-sm bg-primary">
  <ul class="navbar-nav ml-3">
    <li class="nav-item"><a class="nav-link text-white" href="customer_welcome.jsp">Home</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=myAccountDetails">Account</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=changepassword">Change Password</a></li>
  </ul>
  <a href="MainController?task=logout_user" class="btn btn-warning text-dark ml-auto">Logout</a>
</nav>

<!-- Alert -->
<% String message=request.getParameter("message"); 
if(message!=null && !message.isEmpty()){ %>
<div class="col-sm-12 mt-3 text-center">
  <div class="alert alert-info alert-dismissible fade show" style="width:50%; margin:0 auto;">
    <button type="button" class="close" data-dismiss="alert">&times;</button>
    <strong><%=message %></strong>
  </div>
</div>
<% } %>

<!-- Transfer Form -->
<div class="container mt-4">
 <div class="col-sm-7 mx-auto">
      <div class="transfer-card">
      <h3 class="mb-3">Fund Transfer</h3><hr>
      <form action="MainController" method="post">
          <div class="form-group">
            <label>Account Number:</label>
            <input type="text" class="form-control" placeholder="Enter Account No." id="acc_no" name="acc_no" required>
          </div>
          <div class="form-group">
            <label>Name:</label>
            <input type="text" class="form-control" placeholder="Enter Name" id="name" name="name" required>
          </div>
          <div class="form-group">
            <label>Amount:</label>
            <input type="number" class="form-control" placeholder="Enter Amount" id="amount" name="amount" required>
          </div>
          <div class="form-group">
            <label>Password:</label>
            <input type="password" class="form-control" placeholder="Enter Password" id="password" name="password" required>
          </div>
          <button type="submit" class="btn btn-transfer btn-block" name="task" value="transfer">Pay Now</button>
      </form>
       </div> 
  </div>
</div>

</body>
</html>

<%@page import="com.banking.beans.Employee"%>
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
<title>Change Password</title>
</head>
<body>

<!-- Top Navbar -->
<nav class="navbar navbar-expand-sm bg-primary navbar-dark">
  <a class="navbar-brand" href="#">
    <img src="images/bank_logo.png" alt="Logo" style="width:50px;">
  </a>
  <h3 class="navbar-brand">FAST MONEY</h3>

  <%
    Employee emp = (Employee) session.getAttribute("employee");
    String task;
    if(emp.getPost().equalsIgnoreCase("Manager"))
        task="manager_home";
    else if(emp.getPost().equalsIgnoreCase("Officer"))
        task="officer_home";
    else
        task="cashier_home";
  %>

  <div class="ml-auto d-flex align-items-center">
    <span class="badge badge-light p-2 mr-2 text-dark">
      <%= emp.getName() %>
    </span>
    <a href="MainController?task=logout_officer" class="btn btn-warning btn-sm">Logout</a>
  </div>
</nav>

<!-- Second Navbar -->
<nav class="navbar navbar-expand-sm bg-primary">
  <ul class="navbar-nav ">
    <li class="nav-item">
      <a class="nav-link text-white" href="MainController?task=<%=task%>">Home</a>
    </li>
  </ul>
</nav>

<br>

<!-- Message Alert -->
<%
  String message = request.getParameter("message");
  if (message != null && message.length() != 0) {
%>
<div class="col-sm-12">
  <div class="alert alert-info alert-dismissible fade show w-50 mx-auto">
    <button type="button" class="close" data-dismiss="alert">&times;</button>
    <strong><%= message %></strong>
  </div>
</div>
<% } %>

<!-- Change Password Form -->
<div class="container">
  <div class="row justify-content-center">
    <div class="col-sm-7">
      <div class="card shadow-lg">
        <div class="card-body">
          <h3 class="card-title">Change Password</h3>
          <hr>
          <form action="MainController" method="post">
            <div class="form-group">
              <label>Current Password:</label>
              <input type="password" class="form-control" placeholder="Enter current password" name="password" required>
            </div>
            <div class="form-group">
              <label>New Password:</label>
              <input type="password" class="form-control" placeholder="Enter new password" name="newpassword" required>
            </div>
            <div class="form-group">
              <label>Confirm Password:</label>
              <input type="password" class="form-control" placeholder="Re-enter password" name="repassword" required>
            </div>
            <button type="submit" class="btn btn-success" name="task" value="officer_password">Done</button>
          </form>
        </div>
      </div>
    </div>
  </div>
</div>

</body>
</html>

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
<title>Add New Branch</title>

<style>
  body {
    background-color: #f8f9fa;
  }
  .form-card {
    max-width: 600px;
    margin: auto;
    background: #fff;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
  }
  .form-card h2 {
    margin-bottom: 15px;
  }
</style>
</head>

<body>  

<!-- Top Navbar -->
<nav class="navbar navbar-expand-sm navbar-dark bg-primary">
   <a class="navbar-brand" href="#">
    <img src="images/bank_logo.png" alt="Logo" style="width:50px;">
  </a>
  <h3 class="navbar-brand mb-0">FAST MONEY</h3>
  <div class="ml-auto d-flex align-items-center">
    <span class="text-white mr-3">Admin</span>
    <a href="index.jsp" class="btn btn-warning btn-sm border border-danger">Logout</a>
  </div>
</nav>

<!-- Secondary Navbar -->
<nav class="navbar navbar-expand-sm navbar-dark bg-primary">
  <ul class="navbar-nav ml-2">
    <li class="nav-item">
      <a class="nav-link text-white" href="MainController?task=admin_home">Home</a>
    </li>
  </ul>
</nav>

<br>

<!-- Alert Message -->
<%
 String message=(String)request.getParameter("message");
 if(message!=null){
%>
<div class="alert alert-info alert-dismissible fade show mx-auto" style="max-width:500px;">
  <button type="button" class="close" data-dismiss="alert">&times;</button>
  <strong><%=message %></strong>
</div>
<% } %>

<!-- Form -->
<div class="container">
  <div class="form-card">
    <h2>Add New Branch</h2>
    <hr>
    <form action="MainController" method="post">
      <div class="form-group">
        <label for="name">Branch Name:</label>
        <input type="text" class="form-control" placeholder="Enter branch name" id="name" name="name" required>
      </div>
      <div class="form-group">
        <label for="city">City:</label>
        <input type="text" class="form-control" placeholder="Enter city" id="city" name="city" required>
      </div>
      <div class="form-group">
        <label for="state">State:</label>
        <input type="text" class="form-control" placeholder="Enter state" id="state" name="state" required>
      </div>
      <button type="submit" class="btn btn-primary" name="task" value="newBranch">Save</button>
    </form>
  </div>
</div>

</body>
</html>

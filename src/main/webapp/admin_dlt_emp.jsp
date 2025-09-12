<%@page import="java.util.List"%>
<%@page import="com.banking.beans.*"%>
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
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<title>Delete Employee</title>

<style>
/* Bootstrap validation */
.was-validated .form-control:invalid {
  border-color: #dc3545;
}
.was-validated .form-control:valid {
  border-color: #28a745;
}
</style>
</head>
<body class="bg-light">

<!-- Top Navbar -->
<nav class="navbar navbar-expand-sm bg-primary navbar-dark">
  <a class="navbar-brand" href="#">
    <img src="images/bank_logo.png" alt="Logo" style="width:50px;">
  </a>
  <h3 class="navbar-brand mb-0">FAST MONEY</h3>
  <div class="ml-auto d-flex align-items-center">
    <i class="bi bi-person-circle text-white" style="font-size:1.6rem;"></i>
    <span class="text-white ml-2">Admin</span>
    <a href="index.jsp" class="btn btn-warning btn-sm ml-3 border border-danger">Logout</a>
  </div>
</nav>

<!-- Secondary Navbar -->
<nav class="navbar navbar-expand-sm bg-primary">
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
<div class="col-sm-12">
  <div class="alert alert-info alert-dismissible fade show mx-auto" style="width:50%;">
    <button type="button" class="close" data-dismiss="alert">&times;</button>
    <strong><%=message %></strong>
  </div>
</div>
<% } %>

<!-- Search Employee Form -->
<div class="container">
  <div class="border border-light rounded-lg shadow-lg p-4 mb-4 bg-white mx-auto" style="max-width:500px;">
    <form action="MainController" method="post" class="needs-validation" novalidate>
      <div class="form-group">
        <label for="emp_id">Employee ID:</label>
        <input type="text" class="form-control" id="emp_id" name="emp_id" placeholder="Enter the employee id" required>
        <div class="invalid-feedback">Please enter Employee ID.</div>
      </div>
      <button type="submit" class="btn btn-success btn-block" name="task" value="admin_found_emp">Search</button>
    </form>
  </div>
</div>

<%
Employee emp=(Employee)request.getAttribute("employee");
if(emp!=null)
{
%>
<!-- Employee Details -->
<div class="container">
  <div class="border border-light rounded-lg shadow-lg p-4 mb-4 bg-white mx-auto" style="max-width:700px;">
    <h4 class="mb-3">Employee Details</h4>
    <hr>
    <form action="MainController" method="post" class="needs-validation" novalidate>
      <div class="form-group">
        <label>Employee ID:</label>
        <input type="text" class="form-control" value="<%=emp.getEmp_id()%>" name="emp_id" readonly>
      </div>
      <div class="form-group">
        <label>Name:</label>
        <input type="text" class="form-control" value="<%=emp.getName()%>" name="name" required>
      </div>
      <div class="form-group">
        <label>Email address:</label>
        <input type="email" class="form-control" value="<%=emp.getEmail()%>" name="emailid" required>
      </div>
      <div class="form-group">
        <label>Password:</label>
        <input type="password" class="form-control" value="<%=emp.getPassword()%>" name="password" required>
      </div>
      <div class="form-group">
        <label>Gender:</label>
        <input type="text" class="form-control" value="<%=emp.getGender()%>" name="gender" required>
      </div>
      <div class="form-group">
        <label>Address:</label>
        <input type="text" class="form-control" value="<%=emp.getAddress()%>" name="address" required>
      </div>
      <div class="form-row">
        <div class="form-group col-md-6">
          <label>City:</label>
          <input type="text" class="form-control" value="<%=emp.getCity()%>" name="city" required>
        </div>
        <div class="form-group col-md-6">
          <label>State:</label>
          <input type="text" class="form-control" value="<%=emp.getState()%>" name="state" required>
        </div>
      </div>
      <div class="form-group">
        <label>Mobile:</label>
        <input type="text" class="form-control" value="<%=emp.getPno()%>" name="pno" maxlength="10" required>
      </div>
      <div class="form-group">
        <label>Aadhaar:</label>
        <input type="text" class="form-control" value="<%=emp.getAdhaar()%>" name="adhaar" maxlength="12" required>
      </div>
      <div class="form-group">
        <label>PAN:</label>
        <input type="text" class="form-control" value="<%=emp.getPan()%>" name="pan" required>
      </div>
      <button type="submit" class="btn btn-danger btn-block" name="task" value="delete_emp">Delete</button>
    </form>
  </div>
</div>
<%
}
%>

<!-- JS for validation and numeric input -->
<script>
(function () {
  'use strict';
  window.addEventListener('load', function () {
    var forms = document.getElementsByClassName('needs-validation');
    Array.prototype.filter.call(forms, function (form) {
      form.addEventListener('submit', function (event) {
        if (form.checkValidity() === false) {
          event.preventDefault();
          event.stopPropagation();
        }
        form.classList.add('was-validated');
      }, false);
    });
  }, false);

  // Mobile & Aadhaar numeric only
  var mobile = document.querySelector('input[name="pno"]');
  if(mobile){
    mobile.addEventListener('input', function(){
      this.value = this.value.replace(/[^0-9]/g,'').slice(0,10);
    });
  }
  var adhaar = document.querySelector('input[name="adhaar"]');
  if(adhaar){
    adhaar.addEventListener('input', function(){
      this.value = this.value.replace(/[^0-9]/g,'').slice(0,12);
    });
  }
})();
</script>

</body>
</html>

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
<title>Add Employee</title>

<style>
/* Bootstrap validation */
.was-validated .form-control:invalid,
.was-validated .form-check-input:invalid {
  border-color: #dc3545;
}
.was-validated .form-control:valid,
.was-validated .form-check-input:valid {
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

<!-- Form Container -->
<div class="container">
  <div class="border border-light rounded-lg shadow-lg p-4 mb-4 bg-white mx-auto" style="max-width:700px;"> 
    <h2 class="mb-3">Employee Registration</h2>
    <hr>
    <h6 class="text-muted mb-4">Kindly provide the following details</h6>
    
    <form action="MainController" method="post" class="needs-validation" novalidate>
      <div class="form-group">
        <label for="name">Name:</label>
        <input type="text" class="form-control" placeholder="Enter name" id="name" name="name" required>
        <div class="invalid-feedback">Please enter employee name.</div>
      </div>

      <div class="form-group">
        <label>Post:</label><br>
        <div class="form-check form-check-inline">
          <input type="radio" class="form-check-input" name="post" value="cashier" required>
          <label class="form-check-label">Cashier</label>
        </div>
        <div class="form-check form-check-inline">
          <input type="radio" class="form-check-input" name="post" value="officer">
          <label class="form-check-label">Officer</label>
        </div>
        <div class="form-check form-check-inline">
          <input type="radio" class="form-check-input" name="post" value="Manager">
          <label class="form-check-label">Manager</label>
        </div>
        <div class="invalid-feedback d-block">Please select a post.</div>
      </div>

      <div class="form-group">
        <label for="branchCode">Branch:</label>
        <input type="text" class="form-control" placeholder="Enter branch code" id="branchCode" name="branchCode" required>
        <div class="invalid-feedback">Branch code is required.</div>
      </div>

      <div class="form-group">
        <label>Gender:</label><br>
        <div class="form-check form-check-inline">
          <input type="radio" class="form-check-input" name="gender" value="Male" required>
          <label class="form-check-label">Male</label>
        </div>
        <div class="form-check form-check-inline">
          <input type="radio" class="form-check-input" name="gender" value="Female">
          <label class="form-check-label">Female</label>
        </div>
        <div class="form-check form-check-inline">
          <input type="radio" class="form-check-input" name="gender" value="Others">
          <label class="form-check-label">Others</label>
        </div>
        <div class="invalid-feedback d-block">Please select gender.</div>
      </div>

      <div class="form-group">
        <label for="emailid">Email address:</label>
        <input type="email" class="form-control" placeholder="Enter email" id="email" name="emailid" required>
        <div class="invalid-feedback">Please enter a valid email.</div>
      </div>

      <div class="form-group">
        <label for="address">Address:</label>
        <input type="text" class="form-control" placeholder="Enter address" id="address" name="address" required>
        <div class="invalid-feedback">Please enter address.</div>
      </div>

      <div class="form-row">
        <div class="form-group col-md-6">
          <label for="city">City:</label>
          <input type="text" class="form-control" placeholder="Enter city" id="city" name="city" required>
          <div class="invalid-feedback">Please enter city.</div>
        </div>
        <div class="form-group col-md-6">
          <label for="state">State:</label>
          <input type="text" class="form-control" placeholder="Enter state" id="state" name="state" required>
          <div class="invalid-feedback">Please enter state.</div>
        </div>
      </div>

      <div class="form-group">
        <label for="pno">Mobile:</label>
        <input type="text" class="form-control" placeholder="Enter 10-digit mobile number" id="pno" name="pno" maxlength="10" pattern="\\d{10}" required>
        <div class="invalid-feedback">Please enter a valid 10-digit mobile number.</div>
      </div>

      <div class="form-group">
        <label for="adhaar">Aadhaar:</label>
        <input type="text" class="form-control" placeholder="Enter 12-digit Aadhaar" id="adhaar" name="adhaar" maxlength="12" pattern="\\d{12}" required>
        <div class="invalid-feedback">Aadhaar must be 12 digits.</div>
      </div>

      <div class="form-group">
        <label for="pan">PAN:</label>
        <input type="text" class="form-control" placeholder="Enter PAN (e.g. ABCDE1234F)" id="pan" name="pan" pattern="[A-Z]{5}[0-9]{4}[A-Z]{1}" required>
        <div class="invalid-feedback">Please enter a valid PAN (e.g. ABCDE1234F).</div>
      </div>

      <div class="text-center">
        <button type="submit" class="btn btn-primary px-5" name="task" value="newEmployee">Submit</button>
      </div>
    </form>
  </div>
</div>

<!-- JS for Bootstrap validation -->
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

  // Mobile & Aadhaar: only numeric input
  document.getElementById("pno").addEventListener("input", function () {
    this.value = this.value.replace(/[^0-9]/g,'').slice(0,10);
  });
  document.getElementById("adhaar").addEventListener("input", function () {
    this.value = this.value.replace(/[^0-9]/g,'').slice(0,12);
  });
})();
</script>

</body>
</html>

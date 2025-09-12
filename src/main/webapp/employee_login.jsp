<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Employee Login</title>

<!-- Bootstrap CSS -->
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.1/dist/css/bootstrap.min.css">
<!-- Bootstrap Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/jquery@3.6.0/dist/jquery.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.1/dist/js/bootstrap.bundle.min.js"></script>
</head>

<body class="bg-light">

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container">
    <a class="navbar-brand d-flex align-items-center" href="index.jsp">
      <img src="images/bank_logo.png" alt="Logo" style="width:45px;" class="mr-2">
      <span class="fw-bold">FAST MONEY</span>
    </a>
    <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ml-auto">
        <li class="nav-item">
          <a class="nav-link text-white d-flex align-items-center" href="index.jsp">
            <i class="bi bi-house-door me-2 pr-1"></i> Home
          </a>
        </li>
      </ul>
    </div>
  </div>
</nav>

<!-- Alert message -->
<div class="container mt-3">
  <% String message=request.getParameter("message"); 
     if(message!=null && message.length()!=0) { %>
    <div class="alert alert-info alert-dismissible fade show text-center mx-auto" style="max-width:600px;">
      <button type="button" class="close" data-dismiss="alert">&times;</button>
      <strong><%=message %></strong>
    </div>
  <% } %>
</div>

<!-- Login Card -->
<div class="container d-flex justify-content-center align-items-center" style="min-height:80vh;">
  <div class="card shadow-lg rounded-lg p-4" style="max-width: 450px; width:100%;">
    <div class="text-center mb-3">
      <i class="bi bi-briefcase-fill text-primary" style="font-size: 2rem;"></i>
      <h4 class="mt-2">Employee Login</h4>
    </div>
    <hr>

    <form action="MainController" method="post">
      <!-- Employee ID -->
      <div class="form-group">
        <label for="emp_id">Employee ID</label>
        <div class="input-group">
          <div class="input-group-prepend">
            <span class="input-group-text"><i class="bi bi-person-badge"></i></span>
          </div>
          <input type="text" class="form-control" id="emp_id" name="emp_id" placeholder="Enter Employee ID">
        </div>
      </div>

      <!-- Password -->
      <div class="form-group">
        <label for="password">Password</label>
        <div class="input-group">
          <div class="input-group-prepend">
            <span class="input-group-text"><i class="bi bi-lock-fill"></i></span>
          </div>
          <input type="password" class="form-control" id="password" name="password" placeholder="Enter Password">
        </div>
      </div>

      <!-- Post -->
      <div class="form-group">
        <label class="d-block">Designation</label>
        <div class="d-flex justify-content-between">
          <div class="form-check">
            <input type="radio" class="form-check-input" name="post" value="cashier" id="cashier">
            <label class="form-check-label" for="cashier"><i class="bi bi-cash-stack mr-1"></i> Cashier</label>
          </div>
          <div class="form-check">
            <input type="radio" class="form-check-input" name="post" value="officer" id="officer">
            <label class="form-check-label" for="officer"><i class="bi bi-person-workspace mr-1"></i> Officer</label>
          </div>
          <div class="form-check">
            <input type="radio" class="form-check-input" name="post" value="Manager" id="manager">
            <label class="form-check-label" for="manager"><i class="bi bi-award-fill mr-1"></i> Manager</label>
          </div>
        </div>
      </div>

      <!-- Submit -->
      <div class="form-group text-center mt-4">
        <button type="submit" class="btn btn-primary btn-block" name="task" value="employee_login">
          <i class="bi bi-box-arrow-in-right mr-1"></i> Login
        </button>
      </div>
    </form>
  </div>
</div>

</body>
</html>

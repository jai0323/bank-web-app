<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Fast Money</title>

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
      <img src="images/bank_logo.png" alt="Logo" style="width:45px; margin-right:10px;">
      <span class="fw-bold">FAST MONEY</span>
    </a>
    <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ml-auto">
        <li class="nav-item">
          <a class="nav-link active text-white d-flex align-items-center" href="index.jsp">
             <i class="bi bi-house-door me-2 pr-1"></i> Home
          </a>
        </li>
      </ul>
      <a href="MainController?task=signup" class="btn btn-success ml-3">
        <i class="bi bi-person-plus-fill mr-1"></i> Create Account
      </a>
    </div>
  </div>
</nav>

<!-- Carousel -->
<div id="demo" class="carousel slide " data-ride="carousel">
  <ol class="carousel-indicators">
    <li data-target="#demo" data-slide-to="0" class="active"></li>
    <li data-target="#demo" data-slide-to="1"></li>
  </ol>

  <div class="carousel-inner text-center">
    <div class="carousel-item active">
      <img src="images/1.png" class="d-block mx-auto img-fluid" alt="poster_1">
    </div>
    <div class="carousel-item">
      <img src="images/2.png" class="d-block mx-auto img-fluid" alt="poster_2">
    </div>
  </div>

  <a class="carousel-control-prev" href="#demo" data-slide="prev">
    <span class="carousel-control-prev-icon"></span>
  </a>
  <a class="carousel-control-next" href="#demo" data-slide="next">
    <span class="carousel-control-next-icon"></span>
  </a>
</div>

<!-- Alert message -->
<div class="container mt-3">
  <% String message=request.getParameter("message"); 
     if(message!=null && message.length()!=0) { %>
    <div class="alert alert-info alert-dismissible fade show text-center mx-auto" style="max-width:700px;">
      <button type="button" class="close" data-dismiss="alert">&times;</button>
      <strong><%=message %></strong>
    </div>
  <% } %>
</div>

<!-- Services & Login -->
<div class="container mt-4">
  <div class="row">
    <!-- Services -->
    <div class="col-lg-8 mb-3">
      <div class="card shadow-sm border-0">
        <div class="card-body">
          <h4 class="card-title"><i class="bi bi-gear-fill text-primary mr-2"></i> Services Available</h4>
          <hr>
          <ul class="list-group list-group-flush">
            <li class="list-group-item"><i class="bi bi-person-plus mr-2 text-success"></i> Online Account Opening</li>
            <li class="list-group-item"><i class="bi bi-arrow-left-right mr-2 text-info"></i> Online Transaction</li>
            <li class="list-group-item"><i class="bi bi-cash-coin mr-2 text-success"></i> Deposit</li>
            <li class="list-group-item"><i class="bi bi-wallet2 mr-2 text-danger"></i> Withdrawal</li>
            <li class="list-group-item"><i class="bi bi-file-earmark-text mr-2 text-primary"></i> Account Statement</li>
            <li class="list-group-item"><i class="bi bi-graph-up-arrow mr-2 text-warning"></i> Daily Transaction Report</li>
            <li class="list-group-item"><i class="bi bi-question-circle mr-2 text-info"></i> Customer Query</li>
          </ul>
        </div>
      </div>
    </div>

    <!-- Login -->
    <div class="col-lg-4">
      <div class="card shadow-sm border-0">
        <div class="card-body">
          <h4 class="card-title text-center"><i class="bi bi-box-arrow-in-right text-primary mr-2"></i> Login</h4>
          <hr>
          <form action="MainController" method="post">
            <!-- Email -->
            <div class="form-group">
              <label for="emailid">Email</label>
              <div class="input-group">
                <div class="input-group-prepend">
                  <span class="input-group-text"><i class="bi bi-envelope-fill"></i></span>
                </div>
                <input type="text" class="form-control" id="emailid" name="emailid" placeholder="Enter Email">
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
            <!-- Buttons -->
            <div class="form-group text-center mt-3">
              <button type="submit" class="btn btn-primary btn-block" name="task" value="customer_login">
                <i class="bi bi-box-arrow-in-right mr-1"></i> Login
              </button>
              <a href="MainController?task=signup" class="btn btn-success btn-block mt-2">
                <i class="bi bi-person-plus-fill mr-1"></i> Create New Account
              </a>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</div>

</body>
</html>

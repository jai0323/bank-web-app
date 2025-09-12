<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<title>Fast Money</title>
<style>
    body {
        background-color: #f5f7fa;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }
    .navbar-brand img {
        width: 45px;
        margin-right: 10px;
    }
    .role-card {
        transition: transform 0.3s ease, box-shadow 0.3s ease;
        border-radius: 12px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.06);
        background: #fff;
        padding: 28px 20px;
        min-height: 180px;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        color: #1f2937;
        text-align: center;
    }
    .role-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 12px 30px rgba(0,0,0,0.12);
    }
    .role-icon {
        font-size: 2.5rem;
        color: #0b5ed7;
        margin-bottom: 14px;
    }
    .role-title {
        font-weight: 700;
        margin-bottom: 6px;
        color: #0b5ed7;
    }
    .role-desc {
        font-size: 0.95rem;
        color: #6b7280;
    }
    .carousel-inner img {
        border-radius: 12px;
        max-height: 450px;
        object-fit: cover;
    }
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container">
    <!-- Logo + Brand -->
    <a class="navbar-brand d-flex align-items-center" href="index.jsp">
      <img src="images/bank_logo.png" alt="Logo" style="width:45px; margin-right:10px;">
      <span class="fw-bold">FAST MONEY</span>
    </a>

    <!-- Mobile Toggler -->
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>

    <!-- Nav Links -->
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto">

        <!-- Home with icon -->
        <li class="nav-item">
          <a class="nav-link active text-white d-flex align-items-center" href="index.jsp">
            <i class="bi bi-house-door me-2"></i> Home
          </a>
        </li>

      </ul>
    </div>
  </div>
</nav>

<!-- Bootstrap Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">


<!-- Hero Section with Role Selection -->
<div class="container my-5">
  <div class="row g-4 text-center">
    <div class="col-md-4">
      <a href="administrator_index.jsp" class="text-decoration-none">
        <div class="role-card">
          <i class="bi bi-shield-lock role-icon"></i>
          <div class="role-title">Administrator</div>
          <div class="role-desc">Manage bank operations & users</div>
        </div>
      </a>
    </div>

    <div class="col-md-4">
      <a href="employee_login.jsp" class="text-decoration-none">
        <div class="role-card">
          <i class="bi bi-briefcase role-icon"></i>
          <div class="role-title">Officer</div>
          <div class="role-desc">Employee portal login</div>
        </div>
      </a>
    </div>

    <div class="col-md-4">
      <a href="customer_index.jsp" class="text-decoration-none">
        <div class="role-card">
          <i class="bi bi-people role-icon"></i>
          <div class="role-title">Customer</div>
          <div class="role-desc">Access your banking services</div>
        </div>
      </a>
    </div>
  </div>
</div>

<!-- Carousel -->
<div class="container mb-5">
  <div id="mainCarousel" class="carousel slide" data-bs-ride="carousel">
    <div class="carousel-indicators">
      <button type="button" data-bs-target="#mainCarousel" data-bs-slide-to="0" class="active"></button>
      <button type="button" data-bs-target="#mainCarousel" data-bs-slide-to="1"></button>
      
    </div>

    <div class="carousel-inner">
      <div class="carousel-item active">
        <img src="images/1.png" class="d-block w-100" alt="poster_1">
      </div>
      <div class="carousel-item">
        <img src="images/2.png" class="d-block w-100" alt="poster_2">
      </div>
      
    </div>

    <button class="carousel-control-prev" type="button" data-bs-target="#mainCarousel" data-bs-slide="prev">
      <span class="carousel-control-prev-icon" aria-hidden="true"></span>
      <span class="visually-hidden">Previous</span>
    </button>
    <button class="carousel-control-next" type="button" data-bs-target="#mainCarousel" data-bs-slide="next">
      <span class="carousel-control-next-icon" aria-hidden="true"></span>
      <span class="visually-hidden">Next</span>
    </button>
  </div>
</div>

</body>
</html>

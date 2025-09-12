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
<title>BNA</title>
</head>
<body>
<%
  Employee emp=(Employee)session.getAttribute("employee");
  Cashinhand c=(Cashinhand)request.getAttribute("cashinhand");
%>

<!-- Top Navbar -->
<nav class="navbar navbar-expand-sm bg-primary navbar-dark">
   <a class="navbar-brand" href="#">
    <img src="images/bank_logo.png" alt="Logo" style="width:50px;">
  </a>
  <h3><a class="navbar-brand" href="#">FAST MONEY</a></h3>
  <a href="#" class="rounded-circle bg-light ml-auto">
    <h4 class="px-2"><%= emp != null ? emp.getName() : "User" %></h4>
  </a>
</nav>

<!-- Menu Navbar -->
<nav class="navbar navbar-expand-sm bg-primary navbar-dark px-3">
  <ul class="navbar-nav">
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=cashier_home">Home</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=customer_details">Account Details</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=goto_exchange">Exchange</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=transaction">Transactions</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=atm_eod">ATM</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=bna_eod">BNA</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="officer_password.jsp">Change Password</a></li>
  </ul>

  <span class="ml-auto p-2 rounded">
    &nbsp;<a href="MainController?task=logout_officer" class="btn btn-warning btn-sm ml-2">Logout</a>
  </span>
</nav>

<br>

<%
 String message=(String)request.getAttribute("message");
 if(message!=null){ %>
    <div class="col-sm-12">
      <div class="alert alert-info alert-dismissible fade show" style="width:50%;margin-left: 25%;">
        <button type="button" class="close" data-dismiss="alert">&times;</button>
        <strong><%=message %></strong>
      </div>
    </div>
<% } 

Bna_eod atm=(Bna_eod)request.getAttribute("bna");
%>

<div class="container my-4">
  <form action="MainController" method="post">
    
    <!-- Account Details Card -->
    <div class="card shadow-sm mb-4">
      <div class="card-header bg-primary text-white">Account Details</div>
      <div class="card-body">
        <div class="row g-3">
          <div class="col-md-6">
            <label class="form-label">Account</label>
            <input type="text" class="form-control" name="acc_no" id="acc_no"
              value="BNA:<%=atm.getBranchCode()%>" required>
          </div>
          <div class="col-md-6">
            <label class="form-label">Opening Balance</label>
            <input type="number" class="form-control" name="opening_bal" id="opening_bal"
              value="<%=atm.getOpening_bal()%>" required>
          </div>
          <div class="col-md-6">
            <label class="form-label">BNA Replenished Amt</label>
            <input type="number" class="form-control" name="replenished" id="replenished"
              value="<%=atm.getCur_bal()-atm.getOpening_bal()%>" required>
          </div>
          <div class="col-md-6">
            <label class="form-label">Drawing Power</label>
            <input type="number" class="form-control" name="drawingPower" id="drawingPower"
              value="100000" required>
          </div>
        </div>
      </div>
    </div>

    <!-- Cassette Balances -->
    <div class="card shadow-sm mb-4">
      <div class="card-header bg-primary text-white">Remaining Cassettes</div>
      <div class="card-body">
        <div class="row g-3">
          <div class="col-md-3">
            <label class="form-label">2000</label>
            <input type="number" class="form-control" name="r2000" id="r2000"
              value="<%=atm.getN2000()%>" required>
          </div>
          <div class="col-md-3">
            <label class="form-label">500</label>
            <input type="number" class="form-control" name="r500" id="r500"
              value="<%=atm.getN500()%>" required>
          </div>
          <div class="col-md-3">
            <label class="form-label">200</label>
            <input type="number" class="form-control" name="r200" id="r200"
              value="<%=atm.getN200()%>" required>
          </div>
          <div class="col-md-3">
            <label class="form-label">100</label>
            <input type="number" class="form-control" name="r100" id="r100"
              value="<%=atm.getN100()%>" required>
          </div>
          <div class="col-md-3 mt-3">
            <label class="form-label">50</label>
            <input type="number" class="form-control" name="r50" id="r50"
              value="<%=atm.getN50()%>" required>
          </div>
        </div>
      </div>
    </div>

    <!-- Physical Cash -->
    <div class="card shadow-sm mb-4">
      <div class="card-header bg-primary text-white">Remaining Physical Cash</div>
      <div class="card-body">
        <div class="row g-3">
          <div class="col-md-3">
            <label class="form-label">2000</label>
            <input type="number" class="form-control" name="n2000" id="n2000" required>
          </div>
          <div class="col-md-3">
            <label class="form-label">500</label>
            <input type="number" class="form-control" name="n500" id="n500" required>
          </div>
          <div class="col-md-3">
            <label class="form-label">200</label>
            <input type="number" class="form-control" name="n200" id="n200" required>
          </div>
          <div class="col-md-3">
            <label class="form-label">100</label>
            <input type="number" class="form-control" name="n100" id="n100" required>
          </div>
          <div class="col-md-3 mt-3">
            <label class="form-label">50</label>
            <input type="number" class="form-control" name="n50" id="n50" required>
          </div>
          <div class="col-md-4 mt-3">
            <label class="form-label">Total</label>
            <input type="number" class="form-control" name="addTotal" id="addTotal" required>
          </div>
        </div>
      </div>
    </div>

    <!-- Closing Details -->
    <div class="card shadow-sm mb-4">
      <div class="card-header bg-primary text-white">Closing Details</div>
      <div class="card-body">
        <div class="row g-3">
          <div class="col-md-6">
            <label class="form-label">BNA Dispense</label>
            <input type="number" class="form-control" name="dispense" id="dispense" required>
          </div>
          <div class="col-md-6">
            <label class="form-label">Net Closing Balance</label>
            <input type="number" class="form-control" name="closing_bal" id="closing_bal" required>
          </div>
        </div>
      </div>
    </div>

    <!-- Submit Button -->
    <div class="text-center mb-5">
      <button type="submit" class="btn btn-success px-5" name="task" value="bna">Submit</button>
    </div>

  </form>
<script src="bna_eod.js"></script>
</div>

</body>
</html>

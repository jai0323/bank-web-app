<%@page import="com.banking.beans.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<title>ATM</title>
</head>
<body>
<%
   Employee emp = (Employee) session.getAttribute("employee");
   Cashinhand c = (Cashinhand) request.getAttribute("cashinhand");
   Atm_eod atm = (Atm_eod) request.getAttribute("atm");
   String message = (String) request.getAttribute("message");
%>

<!-- Navbar -->
<nav class="navbar navbar-expand-sm bg-primary navbar-dark">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">
      <img src="images/bank_logo.png" alt="Logo" style="width:50px;">
    </a>
    <h3 class="navbar-brand">FAST MONEY</h3>
    <span class="ms-auto bg-light rounded px-3 py-1">
      <%= emp.getName() %>
    </span>
  </div>
</nav>

<!-- Sub Navbar -->
<nav class="navbar navbar-expand-sm bg-primary">
  <div class="container-fluid">
    <ul class="navbar-nav">
      <li class="nav-item"><a class="nav-link text-white" href="MainController?task=cashier_home">Home</a></li>
      <li class="nav-item"><a class="nav-link text-white" href="MainController?task=customer_details">Account Details</a></li>
      <li class="nav-item"><a class="nav-link text-white" href="MainController?task=goto_exchange">Exchange</a></li>
      <li class="nav-item"><a class="nav-link text-white" href="MainController?task=transaction">Transactions</a></li>
      <li class="nav-item"><a class="nav-link text-white" href="MainController?task=atm_eod">ATM</a></li>
      <li class="nav-item"><a class="nav-link text-white" href="MainController?task=bna_eod">BNA</a></li>
      <li class="nav-item"><a class="nav-link text-white" href="officer_password.jsp">Change Password</a></li>
    </ul>
    <a href="MainController?task=logout_officer" class="btn btn-warning btn-sm ms-auto">Logout</a>
  </div>
</nav>

<!-- Message -->
<% if(message != null) { %>
  <div class="alert alert-info alert-dismissible fade show mx-auto mt-3 w-50" role="alert">
    <strong><%= message %></strong>
    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
  </div>
<% } %>

<div class="container mt-4">
  <form action="MainController" method="post" class="needs-validation" novalidate>

    <!-- Opening Details -->
    <div class="row mb-3">
      <div class="col-md-6">
        <label class="form-label">Account</label>
        <input type="text" class="form-control" name="acc_no" value="<%= atm.getAcc_no() %>:ATM" required>
      </div>
      <div class="col-md-6">
        <label class="form-label">Opening Balance</label>
        <input type="number" class="form-control" name="opening_bal" value="<%= atm.getOpening_bal() %>" required>
      </div>
    </div>

    <div class="row mb-3">
      <div class="col-md-6">
        <label class="form-label">Dispensed Amount</label>
        <input type="number" class="form-control" name="dispense" value="<%= atm.getOpening_bal() - atm.getCur_bal() %>" readonly>
      </div>
      <div class="col-md-6">
        <label class="form-label">Drawing Power</label>
        <input type="number" class="form-control" name="drawingPower" value="100000" required>
      </div>
    </div>

    <!-- Remaining Cassettes -->
    <h5 class="mt-4">Remaining Cassettes</h5>
    <div class="row mb-3">
      <div class="col-md-3"><label class="form-label">2000</label><input type="number" class="form-control" name="r2000" value="<%= atm.getN2000() %>"></div>
      <div class="col-md-3"><label class="form-label">500</label><input type="number" class="form-control" name="r500" value="<%= atm.getN500() %>"></div>
      <div class="col-md-3"><label class="form-label">200</label><input type="number" class="form-control" name="r200" value="<%= atm.getN200() %>"></div>
      <div class="col-md-3"><label class="form-label">100</label><input type="number" class="form-control" name="r100" value="<%= atm.getN100() %>"></div>
    </div>
    <div class="row mb-3">
      <div class="col-md-3"><label class="form-label">50</label><input type="number" class="form-control" name="r50" value="<%= atm.getN50() %>"></div>
    </div>

    <!-- Add Physical Cash -->
    <h5 class="mt-4">Add Physical Cash</h5>
    <div class="row mb-3">
      <div class="col-md-2"><label class="form-label">2000</label><input type="number" class="form-control" id="n2000" name="n2000" value="0"></div>
      <div class="col-md-2"><label class="form-label">500</label><input type="number" class="form-control" id="n500" name="n500" value="0"></div>
      <div class="col-md-2"><label class="form-label">200</label><input type="number" class="form-control" id="n200" name="n200" value="0"></div>
      <div class="col-md-2"><label class="form-label">100</label><input type="number" class="form-control" id="n100" name="n100" value="0"></div>
      <div class="col-md-2"><label class="form-label">50</label><input type="number" class="form-control" id="n50" name="n50" value="0"></div>
      <div class="col-md-2"><label class="form-label">Total</label><input type="number" class="form-control" id="addTotal" name="addTotal" readonly></div>
    </div>

    <!-- Closing -->
    <h5 class="mt-4">Closing Details</h5>
    <div class="row mb-3">
      <div class="col-md-6">
        <label class="form-label">ATM Replenished</label>
        <input type="text" class="form-control" name="replenished" required>
      </div>
      <div class="col-md-6">
        <label class="form-label">Net Closing Balance</label>
        <input type="number" class="form-control" name="closing_bal" id="closing_bal" required>
      </div>
    </div>

    <button type="submit" class="btn btn-primary px-4" name="task" value="atm">Submit</button>
  </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<!-- Auto Calculation for Physical Cash -->
<script>
function calcTotal() {
  let total =
    (2000 * (parseInt(document.getElementById("n2000").value) || 0)) +
    (500  * (parseInt(document.getElementById("n500").value) || 0)) +
    (200  * (parseInt(document.getElementById("n200").value) || 0)) +
    (100  * (parseInt(document.getElementById("n100").value) || 0)) +
    (50   * (parseInt(document.getElementById("n50").value) || 0));
  document.getElementById("addTotal").value = total;
}
document.querySelectorAll("#n2000,#n500,#n200,#n100,#n50").forEach(inp => {
  inp.addEventListener("input", calcTotal);
});
</script>
</body>
</html>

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
<title>Employee Details</title>

<style>
  .card-detail { background: #fff; padding: 20px; border-radius: 10px; box-shadow: 0 2px 6px rgba(0,0,0,0.1); max-width: 700px; margin: auto; }
  .card-detail h4 { margin-bottom: 20px; }
  .table td { vertical-align: middle; }
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-sm bg-primary navbar-dark">
  <a class="navbar-brand" href="#"><img src="images/bank_logo.png" alt="Logo" style="width:50px;"></a>
  <h3 class="navbar-brand mb-0">FAST MONEY</h3>
  <div class="ml-auto">
    <h5 class="text-white mb-0">Admin</h5>
    <a href="index.jsp" class="btn btn-warning btn-sm ml-2 border border-danger">Logout</a>
  </div>
</nav>

<nav class="navbar navbar-expand-sm bg-primary">
  <ul class="navbar-nav ml-2">
    <li class="nav-item">
      <a class="nav-link text-white" href="MainController?task=admin_home">Home</a>
    </li>
  </ul>
</nav>

<br>

<%
String message = (String)request.getAttribute("message");
if(message != null) {
%>
<div class="container">
  <div class="alert alert-info alert-dismissible fade show text-center" role="alert">
    <strong><%=message %></strong>
    <button type="button" class="close" data-dismiss="alert">&times;</button>
  </div>
</div>
<% } %>

<%
Employee emp = (Employee)request.getAttribute("employee");
if(emp != null) {
%>

<div class="container table-container">
  <div class="card-detail">
    <h4>Employee Details</h4>
    <table class="table table-bordered">
      <tbody>
        <tr><td>Employee ID:</td><td><%=emp.getEmp_id()%></td></tr>
        <tr><td>Name:</td><td><%=emp.getName()%></td></tr>
        <tr><td>Email:</td><td><%=emp.getEmail()%></td></tr>
        <tr><td>Password:</td><td><%=emp.getPassword()%></td></tr>
        <tr><td>Gender:</td><td><%=emp.getGender()%></td></tr>
        <tr><td>Mobile:</td><td><%=emp.getPno()%></td></tr>
        <tr><td>Address:</td><td><%=emp.getAddress()%></td></tr>
        <tr><td>City:</td><td><%=emp.getCity()%></td></tr>
        <tr><td>State:</td><td><%=emp.getState()%></td></tr>
        <tr><td>Adhaar:</td><td><%=emp.getAdhaar()%></td></tr>
        <tr><td>PAN:</td><td><%=emp.getPan()%></td></tr>
        <tr><td>Branch Code:</td><td><%=emp.getBranchCode()%></td></tr>
        <tr><td>Post:</td><td><%=emp.getPost()%></td></tr>
      </tbody>
    </table>
  </div>
</div>

<% } else { %>
<p class="text-center text-muted mt-3">No employee details available.</p>
<% } %>

</body>
</html>

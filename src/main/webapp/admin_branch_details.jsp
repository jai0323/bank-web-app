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
<title>Branch and Employee Details</title>

<style>
  .table-container { margin-top: 20px; }
  .card-table { background: #fff; padding: 15px; border-radius: 10px; box-shadow: 0 2px 6px rgba(0,0,0,0.1); }
  .table thead { background-color: #007bff; color: white; }
  .table-hover tbody tr:hover { background-color: #f1f1f1; }
</style>
</head>
<body>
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

<%
Branch branch = (Branch)request.getAttribute("branch");
List<Employee> employees = (List<Employee>)request.getAttribute("employees");
if(branch != null) {
%>
<div class="container table-container">
  <div class="card-table">
    <h4>Branch Details</h4>
    <table class="table table-bordered">
      <tbody>
        <tr><td>Branch Code:</td><td><%=branch.getBranchCode()%></td></tr>
        <tr><td>Name:</td><td><%=branch.getName()%></td></tr>
        <tr><td>IFSC:</td><td><%=branch.getIfsc()%></td></tr>
        <tr><td>City:</td><td><%=branch.getCity()%></td></tr>
        <tr><td>State:</td><td><%=branch.getState()%></td></tr>
      </tbody>
    </table>
  </div>
</div>
<% } %>

<%
if(employees != null && !employees.isEmpty()) {
%>
<div class="container table-container">
  <div class="card-table">
    <h4>Employees of the Branch</h4>
    <table class="table table-hover table-bordered">
      <thead>
        <tr>
          <th>Emp ID</th>
          <th>Name</th>
          <th>Password</th>
          <th>Post</th>
          <th>City</th>
          <th>State</th>
          <th>Email</th>
        </tr>
      </thead>
      <tbody>
        <%
        for(Employee emp : employees) {
        %>
        <tr>
          <td><%=emp.getEmp_id()%></td>
          <td><%=emp.getName()%></td>
          <td><%=emp.getPassword()%></td>
          <td><%=emp.getPost()%></td>
          <td><%=emp.getCity()%></td>
          <td><%=emp.getState()%></td>
          <td><%=emp.getEmail()%></td>
        </tr>
        <% } %>
      </tbody>
    </table>
  </div>
</div>
<% } else if(branch != null) { %>
<p class="text-center text-muted mt-3">No employees found for this branch.</p>
<% } %>

</body>
</html>

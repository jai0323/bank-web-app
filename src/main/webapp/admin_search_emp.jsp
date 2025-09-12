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
<title>Employee List</title>

<style>
  body { background-color: #f4f6f9; }
   .table-container {  margin: auto; background: #fff; padding: 20px; border-radius: 10px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
  .table th { background-color: #007bff; color: white; }
  .badge-post { font-size: 0.9rem; padding: 0.35em 0.5em; }
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-sm bg-primary navbar-dark">
  <a class="navbar-brand" href="#"><img src="images/bank_logo.png" alt="Logo" style="width:50px;"></a>
  <h3 class="navbar-brand mb-0">FAST MONEY</h3>

  <ul class="navbar-nav ml-3">
    <li class="nav-item">
      <a class="nav-link text-white" href="MainController?task=admin_home">Home</a>
    </li>
    <li class="nav-item">
      <a class="nav-link text-white" href="admin_add_emp.jsp">Add Employee</a>
    </li>
    <li class="nav-item">
      <a class="nav-link text-white" href="admin_dlt_emp.jsp">Delete Employee</a>
    </li>
  </ul>

  <div class="ml-auto d-flex align-items-center">
    <i class="bi bi-person-circle text-white" style="font-size:1.6rem;"></i>
    <span class="text-white ml-2">Admin</span>
    <a href="index.jsp" class="btn btn-warning btn-sm ml-3 border border-danger">Logout</a>
  </div>
</nav>

<br>

<!-- Employee Table -->
<div class="container-fluid">
  <div class="card shadow-sm p-3 table-container bg-white">
    <h4 class="mb-3">Employee Details</h4>
    <table class="table table-hover table-striped table-bordered mb-0">
      <thead>
        <tr>
          <th>Emp ID</th>
          <th>Name</th>
          <th>Password</th>
          <th>Branch</th>
          <th>Post</th>
          <th>City</th>
          <th>State</th>
          <th>Email</th>
          <th>Mobile</th>
        </tr>
      </thead>
      <tbody>
        <%
          List<Employee> employees = (List<Employee>)request.getAttribute("employees");
          if(employees != null && !employees.isEmpty()){
              for(Employee emp : employees){
                  String badgeColor = "secondary";
                  switch(emp.getPost().toLowerCase()){
                      case "cashier": badgeColor = "info"; break;
                      case "officer": badgeColor = "success"; break;
                      case "manager": badgeColor = "warning"; break;
                  }
        %>
        <tr>
          <td><%=emp.getEmp_id()%></td>
          <td><%=emp.getName()%></td>
          <td><%=emp.getPassword()%></td>
          <td><%=emp.getBranchCode()%></td>
          <td><span class=""><%=emp.getPost()%></span></td>
          <td><%=emp.getCity()%></td>
          <td><%=emp.getState()%></td>
          <td><%=emp.getEmail()%></td>
          <td><%=emp.getPno()%></td>
        </tr>
        <% } } else { %>
        <tr>
          <td colspan="9" class="text-center">No employees found.</td>
        </tr>
        <% } %>
      </tbody>
    </table>
  </div>
</div>

</body>
</html>

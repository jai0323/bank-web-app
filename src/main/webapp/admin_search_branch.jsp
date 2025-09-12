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
<title>Branch Details</title>

<style>
  body { background-color: #f8f9fa; }
  .table-container { max-width: 900px; margin: auto; background: #fff; padding: 20px; border-radius: 10px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
  .table th { background-color: #007bff; color: white; }
</style>
</head>
<body>

<!-- Top Navbar -->
<nav class="navbar navbar-expand-sm navbar-dark bg-primary">
   <a class="navbar-brand" href="#"><img src="images/bank_logo.png" alt="Logo" style="width:50px;"></a>
   <h3 class="navbar-brand mb-0">FAST MONEY</h3>
   <div class="ml-auto d-flex align-items-center">
     <span class="text-white mr-3">Admin</span>
     <a href="index.jsp" class="btn btn-warning btn-sm border border-danger">Logout</a>
   </div>
</nav>

<!-- Secondary Navbar with Buttons -->
<nav class="navbar navbar-expand-sm navbar-dark bg-primary">
  <ul class="navbar-nav ml-2">
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=admin_home">Home</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="admin_add_branch.jsp">Add Branch</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="admin_dlt_branch.jsp">Delete Branch</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=viewBranch">View Branch</a></li>
  </ul>
</nav>

<br>

<div class="table-container">
  <h4 class="mb-3">Branch Details</h4>
  <%
    List<Branch> branchs = (List<Branch>) request.getAttribute("branchs");
    if(branchs != null && !branchs.isEmpty()){
  %>
  <table class="table table-hover table-bordered">
    <thead>
      <tr>
        <th>Branch Code</th>
        <th>Name</th>
        <th>IFSC</th>
        <th>City</th>
        <th>State</th>
      </tr>
    </thead>
    <tbody>
      <%
        for(Branch branch : branchs){
      %>
      <tr>
        <td><%=branch.getBranchCode()%></td>
        <td><%=branch.getName()%></td>
        <td><%=branch.getIfsc()%></td>
        <td><%=branch.getCity()%></td>
        <td><%=branch.getState()%></td>
      </tr>
      <% } %>
    </tbody>
  </table>
  <%
    } else {
  %>
  <p class="text-center text-muted">No branches found.</p>
  <% } %>
</div>

</body>
</html>

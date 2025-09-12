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
<title>Branch Dashboard</title>

<style>
  body { background-color: #f8f9fa; }
  .sidebar-btns .btn { width: 100%; margin-bottom: 10px; font-weight: 500; }
  .form-card { max-width: 600px; margin: auto; background: #fff; padding: 30px; border-radius: 10px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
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

<!-- Alert Message -->
<%
 String message=(String)request.getParameter("message");
 if(message!=null){
%>
<div class="alert alert-info alert-dismissible fade show mx-auto" style="max-width:500px;">
  <button type="button" class="close" data-dismiss="alert">&times;</button>
  <strong><%=message %></strong>
</div>
<% } %>

<!-- Search Branch Form -->
<div class="container">
  <div class="form-card">
    <h2>Search Branch</h2>
    <hr>
    <form action="MainController" method="post">
      <div class="form-group">
        <label>Branch Code:</label>
        <input type="text" class="form-control" name="branchCode" placeholder="Enter branch code" required>
      </div>
      <button type="submit" class="btn btn-success" name="task" value="admin_found_branch">Search</button>
    </form>
  </div>
</div>

<%
Branch branch=(Branch)request.getAttribute("branch");
if(branch!=null){
%>
<br>
<div class="container">
  <div class="form-card">
    <h4>Branch Details</h4>
    <hr>
    <form action="MainController" method="post">
      <div class="form-group">
        <label>Branch Code:</label>
        <label><%=branch.getBranchCode() %></label>
        <input type="hidden" name="branchCode" value="<%=branch.getBranchCode() %>">
      </div>
      <div class="form-group">
        <label>IFSC:</label>
        <input type="text" class="form-control" name="ifsc" value="<%=branch.getIfsc() %>" required>
      </div>
      <div class="form-group">
        <label>Branch Name:</label>
        <input type="text" class="form-control" name="name" value="<%=branch.getName() %>" required>
      </div>
      <div class="form-group">
        <label>City:</label>
        <input type="text" class="form-control" name="city" value="<%=branch.getCity() %>" required>
      </div>
      <div class="form-group">
        <label>State:</label>
        <input type="text" class="form-control" name="state" value="<%=branch.getState() %>" required>
      </div>
      <button type="submit" class="btn btn-danger" name="task" value="deleteBranch">Delete Branch</button>
    </form>
  </div>
</div>
<% } %>

</body>
</html>

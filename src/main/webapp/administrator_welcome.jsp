<%@page import="com.banking.beans.Employee"%>
<%@page import="com.banking.beans.Branch"%>
<%@page import="java.util.List"%>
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
<!-- Bootstrap Icons -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet">
<title>Admin Dashboard</title>
</head>

<body class="bg-light">

<!-- Top Navbar -->
<nav class="navbar navbar-expand-sm bg-primary navbar-dark">
  <a class="navbar-brand" href="#">
    <img src="images/bank_logo.png" alt="Logo" style="width:50px;">
  </a>
  <h3 class="navbar-brand">FAST MONEY</h3>
  
  <div class="ml-auto d-flex align-items-center">
    <i class="bi bi-person-circle text-white" style="font-size: 1.5rem;"></i>
    <span class="text-white ml-2">Admin</span>
    <a href="MainController?task=logout_officer" class="btn btn-warning btn-sm ml-3 border border-danger">Logout</a>
  </div>
</nav>

<div class="container-fluid mt-4">
  <div class="row">
    <!-- Left side: Actions -->
    <div class="col-md-3">
      <div class="list-group shadow-sm">
        <a href="admin_add_emp.jsp" class="list-group-item list-group-item-action">Add Employee</a>
        <a href="admin_dlt_emp.jsp" class="list-group-item list-group-item-action">Delete Employee</a>
        <a href="MainController?task=adminSearchEmp" class="list-group-item list-group-item-action">Employees List</a>
        <a href="admin_add_branch.jsp" class="list-group-item list-group-item-action">Add Branch</a>
        <a href="admin_dlt_branch.jsp" class="list-group-item list-group-item-action">Delete Branch</a>
        <a href="MainController?task=adminSearchbranch" class="list-group-item list-group-item-action">Branches List</a>
      </div>
    </div>

    <!-- Right side: Tables -->
    <div class="col-md-9">
      <div class="row">
        <!-- Branches -->
        <div class="col-md-6">
          <div class="card shadow mb-4 h-100">
            <div class="card-header bg-primary text-white">
              <h5 class="mb-0">List of Branches</h5>
            </div>
            <div class="card-body" style="height:400px; overflow-y:auto;">
              <table class="table table-hover">
                <thead class="thead-light">
                  <tr>
                    <th>Name</th>
                    <th>Branch Code</th>
                    <th></th>
                  </tr>
                </thead>
                <tbody>
                  <%
                    List<Branch> branchs=(List<Branch>)request.getAttribute("branchs");
                    if(branchs!=null && branchs.size()!=0){
                      for(Branch branch:branchs){
                  %>
                    <tr>
                      <td><%=branch.getName() %></td>
                      <td><%=branch.getBranchCode()%></td>
                      <td>
                        <a href="MainController?task=veiwBranchDetails&branchCode=<%=branch.getBranchCode()%>" 
                           class="btn btn-sm btn-outline-success">View</a>
                      </td>
                    </tr>
                  <% }} %>
                </tbody>
              </table>
            </div>
          </div>
        </div>

        <!-- Employees -->
        <div class="col-md-6">
          <div class="card shadow mb-4 h-100">
            <div class="card-header bg-primary text-white">
              <h5 class="mb-0">List of Employees</h5>
            </div>
            <div class="card-body" style="height:400px; overflow-y:auto;">
              <table class="table table-hover">
                <thead class="thead-light">
                  <tr>
                    <th>Name</th>
                    <th>Employee ID</th>
                    <th></th>
                  </tr>
                </thead>
                <tbody>
                  <%
                    List<Employee> employees=(List<Employee>)request.getAttribute("employees");
                    if(employees!=null && employees.size()!=0){
                      for(Employee employee:employees){
                  %>
                    <tr>
                      <td><%=employee.getName() %></td>
                      <td><%=employee.getEmp_id()%></td>
                      <td>
                        <a href="MainController?task=viewEmployeeDetails&empid=<%=employee.getEmp_id()%>" 
                           class="btn btn-sm btn-outline-success">View</a>
                      </td>
                    </tr>
                  <% }} %>
                </tbody>
              </table>
            </div>
          </div>
        </div>

      </div>
    </div>
  </div>
</div>

</body>
</html>

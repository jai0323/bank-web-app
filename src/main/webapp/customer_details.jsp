<%@page import="java.util.List"%>
<%@page import="com.banking.beans.*"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
<title>Customer Details</title>
</head>
<body>

<%
    Employee emp = (Employee) session.getAttribute("employee");
    String task = "cashier_home";
    if(emp != null) {
        if(emp.getPost().equalsIgnoreCase("Manager")) task = "manager_home";
        else if(emp.getPost().equalsIgnoreCase("officer")) task = "officer_home";
    }
%>

<!-- Navbar -->
<nav class="navbar navbar-expand-sm bg-primary navbar-dark">
    <a class="navbar-brand" href="#">
        <img src="images/bank_logo.png" alt="Logo" style="width:50px;">
        FAST MONEY
    </a>
    <span class="ml-auto rounded-circle bg-light px-3 py-1">
        <h5 class="mb-0"><%= emp != null ? emp.getName() : "" %></h5>
    </span>
</nav>

<!-- Secondary Navbar -->
<nav class="navbar navbar-expand-sm bg-primary">
    <ul class="navbar-nav ml-3">
        <li class="nav-item">
            <a class="nav-link text-white" href="MainController?task=<%= task %>">Home</a>
        </li>
    </ul>
    <a href="MainController?task=logout_officer" class="btn btn-warning text-dark ml-auto">Logout</a>
</nav>

<!-- Display Message -->
<%
    String message = request.getParameter("message");
    if(message != null) {
%>
<div class="alert alert-info alert-dismissible fade show text-center mt-3 mx-auto" style="width:50%">
    <button type="button" class="close" data-dismiss="alert">&times;</button>
    <strong><%= message %></strong>
</div>
<% } %>

<!-- Search Customer -->
<div class="container my-4">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm">
                <div class="card-body">
                    <h5 class="card-title">Search Customer Account</h5>
                    <form action="MainController" method="post">
                        <div class="form-group">
                            <label for="acc_no">Account Number:</label>
                            <input type="text" class="form-control" id="acc_no" name="acc_no" placeholder="Enter the Account No." required>
                        </div>
                        <button type="submit" class="btn btn-success btn-block" name="task" value="search_account">Search</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<%
    User acc = (User) request.getAttribute("account");
    if(acc != null) {
%>
<!-- Customer Details -->
<div class="container my-4">
    <div class="card shadow-sm">
        <div class="card-header bg-primary text-white">
            <h5 class="mb-0">Customer Account Details</h5>
        </div>
        <div class="card-body">
            <form action="MainController" method="post">
                <div class="row">
                    <div class="col-md-4 text-center">
                        <img src="data:image/jpg;base64,<%=request.getAttribute("img") %>" class="img-fluid rounded mb-3"/>
                    </div>
                    <div class="col-md-8">
                        <div class="form-group">
                            <label>Account No.:</label>
                            <input type="text" class="form-control" value="<%= acc.getAcc_no() %>" readonly>
                            <input type="hidden" name="acc_no" value="<%= acc.getAcc_no() %>">
                        </div>
                        <div class="form-group">
                            <label>Customer ID:</label>
                            <input type="text" class="form-control" value="<%= acc.getCustomer_id() %>" readonly>
                        </div>
                        <div class="form-group">
                            <label>Name:</label>
                            <input type="text" class="form-control" name="name" value="<%= acc.getName() %>" required>
                        </div>
                        <div class="form-group">
                            <label>Email:</label>
                            <input type="email" class="form-control" name="emailid" value="<%= acc.getEmailid() %>" required>
                        </div>
                        <div class="form-group">
                            <label>Branch Code:</label>
                            <input type="text" class="form-control" name="branchCode" value="<%= acc.getBranchCode() %>" required>
                        </div>
                        <div class="form-group">
                            <label>Password:</label>
                            <input type="password" class="form-control" name="password" value="<%= acc.getPassword() %>" required>
                        </div>
                        <div class="form-group">
                            <label>Gender:</label>
                            <input type="text" class="form-control" name="gender" value="<%= acc.getGender() %>" required>
                        </div>
                        <div class="form-group">
                            <label>Address:</label>
                            <input type="text" class="form-control" name="address" value="<%= acc.getAddress() %>" required>
                        </div>
                        <div class="form-group">
                            <label>City:</label>
                            <input type="text" class="form-control" name="city" value="<%= acc.getCity() %>" required>
                        </div>
                        <div class="form-group">
                            <label>State:</label>
                            <input type="text" class="form-control" name="state" value="<%= acc.getState() %>" required>
                        </div>
                        <div class="form-group">
                            <label>Mobile:</label>
                            <input type="text" class="form-control" name="pno" value="<%= acc.getPno() %>" required>
                        </div>
                        <div class="form-group">
                            <label>Adhaar:</label>
                            <input type="text" class="form-control" name="adhaar" value="<%= acc.getAdhaar() %>" required>
                        </div>
                        <div class="form-group">
                            <label>PAN:</label>
                            <input type="text" class="form-control" name="pan" value="<%= acc.getPan() %>" required>
                        </div>
                        <button type="submit" class="btn btn-danger btn-block" name="task" value="apply_changes">Apply Changes</button>
                    </div>
                </div>
            </form>
        </div>
    </div>
</div>
<% } %>

</body>
</html>

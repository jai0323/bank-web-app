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
<title>Transaction Report</title>
</head>
<body>
<%
  Employee emp = (Employee) session.getAttribute("employee");
  Cashinhand c = (Cashinhand) request.getAttribute("cashinhand");
  String message = (String) request.getAttribute("message");
  List<Transaction> tt = (List<Transaction>) request.getAttribute("tt");
%>

<!-- Top Navbar -->
<nav class="navbar navbar-expand-sm bg-primary navbar-dark px-3">
    <a class="navbar-brand" href="#"><img src="images/bank_logo.png" style="width:50px;"></a>
    <h3 class="mb-0"><a class="navbar-brand text-white" href="#">FAST MONEY</a></h3>
    <span class="ml-auto bg-light text-dark p-2 rounded">
        <%= emp.getName() %>
    </span>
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

  <span class="ml-auto bg-light text-dark p-2 rounded d-flex align-items-center">
      Branch Balance: 
      <b class="<%= c.getStatus() == 1 ? "text-success" : "text-danger" %> ml-1">Rs. <%= c.getBalance() %></b>
      &nbsp;<a href="MainController?task=logout_officer" class="btn btn-warning btn-sm ml-3">Logout</a>
  </span>
</nav>

<div class="container-fluid mt-3">
    <% if (message != null && !message.isEmpty()) { %>
        <div class="alert alert-info alert-dismissible fade show" style="width:50%; margin:auto;">
            <button type="button" class="close" data-dismiss="alert">&times;</button>
            <strong><%= message %></strong>
        </div>
    <% } %>

    <!-- Cash in Hand Table -->
    <h4>Cash in Hand</h4>
    <table class="table">
        <thead>
            <tr>
                <th>Balance</th><th>2000 notes</th><th>500 notes</th><th>200 notes</th>
                <th>100 notes</th><th>50 notes</th><th>20 notes</th><th>10 notes</th>
                <th>5 notes</th><th>1 notes</th><th>10 coins</th><th>5 coins</th><th>1 coins</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td><%= c.getBalance() %></td>
                <td><%= c.getN2000() %></td>
                <td><%= c.getN500() %></td>
                <td><%= c.getN200() %></td>
                <td><%= c.getN100() %></td>
                <td><%= c.getN50() %></td>
                <td><%= c.getN20() %></td>
                <td><%= c.getN10() %></td>
                <td><%= c.getN5() %></td>
                <td><%= c.getN1() %></td>
                <td><%= c.getC10() %></td>
                <td><%= c.getC5() %></td>
                <td><%= c.getC1() %></td>
            </tr>
        </tbody>
    </table>

    <!-- Transaction Report Table -->
    <h2 class="mt-4">Transaction Report</h2>
    <table class="table">
        <thead>
            <tr>
                <th>Trans-ID</th><th>Account</th><th>Amount</th><th>Date</th>
                <th>2000 notes</th><th>500 notes</th><th>200 notes</th><th>100 notes</th>
                <th>50 notes</th><th>20 notes</th><th>10 notes</th><th>5 notes</th>
                <th>1 notes</th><th>10 coins</th><th>5 coins</th><th>1 coins</th>
            </tr>
        </thead>
        <tbody>
        <% if(tt != null && !tt.isEmpty()) {
            for(Transaction t : tt) { %>
                <tr>
                    <td><%= t.getTran_id() %></td>
                    <% if(t.getSender().equals(emp.getBranchCode() + ":BY CASH")) { %>
                        <td><%= t.getReceiver().split(":")[0] %></td>
                        <td class="text-success"><%= t.getAmount() %></td>
                    <% } else { %>
                        <td><%= t.getSender().split(":")[0] %></td>
                        <td class="text-danger"><%= t.getAmount() %></td>
                    <% } %>
                    <td><%= t.getDot().split(" ")[0] %></td>
                    <td><%= t.getN2000() %></td>
                    <td><%= t.getN500() %></td>
                    <td><%= t.getN200() %></td>
                    <td><%= t.getN100() %></td>
                    <td><%= t.getN50() %></td>
                    <td><%= t.getN20() %></td>
                    <td><%= t.getN10() %></td>
                    <td><%= t.getN5() %></td>
                    <td><%= t.getN1() %></td>
                    <td><%= t.getC10() %></td>
                    <td><%= t.getC5() %></td>
                    <td><%= t.getC1() %></td>
                </tr>
        <%  } } %>
        </tbody>
    </table>
</div>

</body>
</html>

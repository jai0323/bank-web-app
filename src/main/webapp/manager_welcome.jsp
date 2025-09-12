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
<title>Home Page</title>
</head>
<body>
<nav class="navbar navbar-expand-sm  bg-primary navbar-dark ">
   <a class="navbar-brand" href="#">
    <img src="images/bank_logo.png" alt="Logo" style="width:50px;">
  </a>
  <h3><a class="navbar-brand" href="#">FAST MONEY</a></h3>
    <%
  Employee emp=(Employee)session.getAttribute("employee");
  %>
  <a href="#" class=" text-light" style="float: right;margin-left:auto;margin-right:0"> <h4>&nbsp;  <%=emp.getName() %>  &nbsp;</h4> </a>
  
</nav>

<nav class="navbar navbar-expand-sm bg-primary">

  <!-- Links -->
  <ul class="navbar-nav " style="margin-left:20px">
    <li class="nav-item">
      <a class="nav-link text-white " href="MainController?task=manager_home">Home   &nbsp;&nbsp;|</a> 
    </li>
     <li class="nav-item">
      <a class="nav-link text-white" href="MainController?task=customer_details">Account Details &nbsp;&nbsp;|</a>
    </li>
    <li class="nav-item">
      <a class="nav-link text-white" href="MainController?task=managertransaction">Transactions &nbsp;&nbsp;|</a>
    </li>
     <li class="nav-item">
      <a class="nav-link text-white" href="officer_password.jsp">Change Password</a>
    </li>

  </ul>
  <span class="text-white"   style="float: right;margin-left:auto;margin-right:0">
 
  <%Cashinhand c=(Cashinhand)request.getAttribute("cashinhand");%>
   <%if(c.getStatus()==0){ %>
  <b> Branch Balance=</b><b class="text-danger"> Rs.  <%=c.getBalance() %></b>&nbsp;
   <a href="MainController?task=branchStatus&status=<%=c.getStatus() %>" class="btn btn-success  border border-danger" >
     Begin Day </a>
    <%}
    else
    {%>
    <b> Branch Balance=</b><b class="text-success"> Rs.  <%=c.getBalance() %></b>&nbsp;
   <a href="MainController?task=branchStatus&status=<%=c.getStatus() %>" class="btn btn-success  border border-danger" >
  
    End Day
    </a><%} %>
   <a href="MainController?task=logout_officer" class="btn btn-success bg-warning border border-danger "> Logout </a>
</span>
</nav>

<br> 


<!-- Message -->
<%
  String message = (String) request.getAttribute("message");
  if (message != null) {
%>
<div class="alert alert-info alert-dismissible fade show w-50 mx-auto">
  <button type="button" class="close" data-dismiss="alert">&times;</button>
  <strong><%= message %></strong>
</div>
<% } %>

<div class="container-fluid">
  <div class="row">

    <!-- Pending Payments -->
    <div class="col-sm-6 mb-4">
      <div class="card shadow-lg">
        <div class="card-body">
          <h4 class="card-title">Pending Payments</h4><hr>
          <div style="height:300px;overflow-y:auto;">
            <table class="table table-striped">
              <tbody>
                <%
                  Pending_atm_eod patm = (Pending_atm_eod) request.getAttribute("patm");
                  if (patm != null) {
                %>
                <tr>
                  <td><%= patm.getBranchCode() %></td>
                  <td>ATM EOD</td>
                  <td><%= patm.getReplenished() %></td>
                  <td><a href="MainController?task=managerATM&branchCode=<%=patm.getBranchCode()%>" class="btn btn-success btn-sm float-right">Verify</a></td>
                </tr>
                <% } %>

                <%
                  Pending_bna_eod pbna = (Pending_bna_eod) request.getAttribute("pbna");
                  if (pbna != null) {
                %>
                <tr>
                  <td><%= pbna.getBranchCode() %></td>
                  <td>BNA EOD</td>
                  <td><%= pbna.getDispense() %></td>
                  <td><a href="MainController?task=managerBNA&branchCode=<%=pbna.getBranchCode()%>" class="btn btn-success btn-sm float-right">Verify</a></td>
                </tr>
                <% } %>

                <%
                  List<PendingPayment> pps = (List<PendingPayment>) request.getAttribute("pendingPayments");
                  if (pps != null) {
                    for (PendingPayment pp : pps) {
                      if (pp.getStatus() == 0) {
                %>
                <tr>
                  <td><%= pp.getAcc_no() %></td>
                  <td><%= pp.getName() %></td>
                  <td><%= pp.getAmount() %></td>
                  <td><a href="MainController?task=managerPaymentVerify&acc_no=<%=pp.getAcc_no()%>" class="btn btn-success btn-sm float-right">Verify</a></td>
                </tr>
                <% } } } %>
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>

    <!-- Today's Transactions -->
    <div class="col-sm-6 mb-4">
      <div class="card shadow-lg">
        <div class="card-body">
          <h4 class="card-title">Today's Transactions</h4><hr>
          <div style="height:300px;overflow-y:auto;">
            <table class="table table-striped">
              <tbody>
                <%
                  List<Transaction> tt = (List<Transaction>) request.getAttribute("tt");
                  if (tt != null) {
                    for (Transaction t : tt) {
                %>
                <tr>
                  <td><%= t.getTran_id() %></td>
                  <% if (t.getSender().equals(emp.getBranchCode() + ":BY CASH")) { %>
                    <td><%= t.getReceiver() %></td>
                    <td class="text-success">+<%= t.getAmount() %></td>
                  <% } else { %>
                    <td><%= t.getSender() %></td>
                    <td class="text-danger">-<%= t.getAmount() %></td>
                  <% } %>
                </tr>
                <% } } %>
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>

    <!-- New Accounts -->
    <div class="col-sm-6 mb-4">
      <div class="card shadow-lg">
        <div class="card-body">
          <h4 class="card-title">New Accounts for Verification</h4><hr>
          <div style="height:300px;overflow-y:auto;">
            <table class="table table-striped">
              <tbody>
                <%
                  List<User> accounts = (List<User>) request.getAttribute("accounts");
                  if (accounts != null) {
                    for (User account : accounts) {
                %>
                <tr>
                  <td><%= account.getName() %><br><%= account.getEmailid() %></td>
                  <td><a href="MainController?task=verify&acc_no=<%=account.getAcc_no()%>" class="btn btn-success btn-sm float-right">Verify</a></td>
                </tr>
                <% } } %>
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>

    <!-- Customer Queries -->
    <div class="col-sm-6 mb-4">
      <div class="card shadow-lg">
        <div class="card-body">
          <h4 class="card-title">Customer Queries</h4><hr>
          <div style="height:300px;overflow-y:auto;overflow-x:auto;">
            <table class="table table-striped">
              <tbody>
                <%
                  List<Query> report = (List<Query>) request.getAttribute("report");
                  if (report != null) {
                    for (Query q : report) {
                %>
                <tr>
                  <td><%= q.getQ_id() %></td>
                  <td><%= q.getName() %></td>
                  <td><%= q.getCategory() %></td>
                  <td><%= q.getQuery() %></td>
                  <td><%= q.getReply() %></td>
                  <td><a href="MainController?task=replyToQuery&query=<%=q.getQ_id()%>" class="btn btn-success btn-sm">Reply</a></td>
                </tr>
                <% } } %>
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>

  </div>
</div>
</body>


</html>
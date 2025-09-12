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
<title>Cashier Dashboard</title>
<style>
    .notes-coins-section { 
        background: #f8f9fa; padding: 15px; border-radius: 10px; 
    }
    .notes-coins-section h5 { 
        border-bottom: 1px solid #007bff; padding-bottom: 5px; margin-bottom: 10px;
        color: #007bff;
    }
    .note-coin-row { margin-bottom: 10px; }
    .note-coin-row input { width: 100%; }
    .total-box { font-weight: bold; }
</style>
</head>
<body>
<%
Employee emp = (Employee)session.getAttribute("employee");
Cashinhand c = (Cashinhand)request.getAttribute("cashinhand");
String message = (String)request.getAttribute("message");
%>

<nav class="navbar navbar-expand-sm bg-primary navbar-dark">
    <a class="navbar-brand" href="#"><img src="images/bank_logo.png" style="width:50px;"></a>
    <h3><a class="navbar-brand" href="#">FAST MONEY</a></h3>
    <span class="ml-auto bg-light p-2 rounded">
        <%= emp.getName() %>
    </span>
</nav>

<nav class="navbar navbar-expand-sm bg-primary">
  <ul class="navbar-nav ml-3">
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=cashier_home">Home</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=customer_details">Account Details</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=goto_exchange">Exchange</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=transaction">Transactions</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=atm_eod">ATM</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=bna_eod">BNA</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="officer_password.jsp">Change Password</a></li>
  </ul>
  <span class="ml-auto mr-3 bg-light p-2 rounded">
      Branch Balance: <b class="<%= c.getStatus()==1 ? "text-success" : "text-danger" %>">Rs. <%= c.getBalance() %></b>
      &nbsp;<a href="MainController?task=logout_officer" class="btn btn-warning btn-sm">Logout</a>
  </span>
</nav>

<div class="container mt-3">
  <% if(message != null) { %>
    <div class="alert alert-info text-center"><%= message %></div>
  <% } %>

  <div class="row">
    <!-- Deposit/Withdrawal Form -->
    <div class="col-md-6">
      <div class="notes-coins-section">
        <h5>Deposit / Withdrawal</h5>
        <form action="MainController" method="post" id="form">
          <div class="form-group">
            <label>Account Number</label>
            <input type="text" class="form-control" name="acc_no" required>
          </div>
          <div class="form-group">
            <label>Name</label>
            <input type="text" class="form-control" name="name" required>
          </div>
          

          <!-- Notes Section -->
          <h5>Notes</h5>
          <div class="row">
          <% String[][] notes = {
                {"2000","n2000","2_thousand_val"},
                {"500","n500","5_hundred_val"},
                {"200","n200","2_hundred_val"},
                {"100","n100","1_hundred_val"},
                {"50","n50","fifty_val"},
                {"20","n20","twenty_val"},
                {"10","n10","ten_val"},
                {"5","n5","five_val"},
                {"1","n1","one_val"}
          }; %>
          <% for(String[] note: notes) { %>
            <div class="col-6 col-md-4 note-coin-row">
              <label><%= note[0] %> x </label>
              <input type="number" name="<%= note[1] %>" value="0" class="form-control notes-input" 
                     data-multiplier="<%= note[0] %>" data-value-field="<%= note[2] %>">
              <input type="number" id="<%= note[2] %>" class="form-control notes-value mt-1" readonly placeholder="Value">
            </div>
          <% } %>
          </div>

          <!-- Coins Section -->
          <h5 class="mt-3">Coins</h5>
          <div class="row">
          <% String[][] coins = {
                {"10","c10","c10_val"},
                {"5","c5","c5_val"},
                {"1","c1","c1_val"}
          }; %>
          <% for(String[] coin: coins) { %>
            <div class="col-6 col-md-4 note-coin-row">
              <label><%= coin[0] %> x </label>
              <input type="number" name="<%= coin[1] %>" value="0" class="form-control notes-input" 
                     data-multiplier="<%= coin[0] %>" data-value-field="<%= coin[2] %>">
              <input type="number" id="<%= coin[2] %>" class="form-control notes-value mt-1" readonly placeholder="Value">
            </div>
          <% } %>
          </div>
          <div class="form-group">
            <label>Amount</label>
            <input type="text" class="form-control" id="total" name="amount" required>
          </div>

          <input type="hidden" name="branchCode" value="<%= emp.getBranchCode() %>">
          <% if(c.getStatus() == 1) { %>
            <button type="submit" class="btn btn-primary mt-3" name="task" value="deposit">Deposit</button>
            <button type="submit" class="btn btn-danger mt-3" name="task" value="withdrawal">Withdrawal</button>
          <% } else { %>
            <p class="text-info mt-3">Ask manager for access payments</p>
          <% } %>
        </form>
      </div>
    </div>

    <!-- Transactions & Pending -->
    <div class="col-md-6">
      <div class="notes-coins-section mb-3">
        <h5>Today's Transactions</h5>
        <div style="max-height:300px; overflow-y:auto;">
          <table class="table table-striped table-sm">
            <tbody>
              <% List<Transaction> tt=(List<Transaction>)request.getAttribute("tt");
                 if(tt!=null) {
                     for(Transaction t:tt) { %>
                        <tr>
                          <td><%= t.getTran_id() %></td>
                          <% if(t.getSender().equals(emp.getBranchCode()+":BY CASH")) { %>
                              <td><%= t.getReceiver() %></td>
                              <td class="text-success"><%= t.getAmount() %></td>
                          <% } else { %>
                              <td><%= t.getSender() %></td>
                              <td class="text-danger"><%= t.getAmount() %></td>
                          <% } %>
                        </tr>
              <%     } 
                 } %>
            </tbody>
          </table>
        </div>
      </div>

      <div class="notes-coins-section">
        <h5>Pending Payments</h5>
        <div style="max-height:300px; overflow-y:auto;">
          <table class="table table-striped table-sm">
            <tbody>
              <% List<PendingPayment> pps=(List<PendingPayment>)request.getAttribute("pendingPayments");
                 if(pps!=null) {
                     for(PendingPayment pp:pps) { %>
                        <tr>
                          <td><%= pp.getAcc_no() %></td>
                          <td><%= pp.getName() %></td>
                          <td><%= pp.getAmount() %></td>
                          <% if(pp.getStatus()==1) { %>
                              <td><a href="MainController?task=cashierCompletePayment&acc_no=<%=pp.getAcc_no()%>">
                                  <button type="button" class="btn btn-success btn-sm">Verify</button></a></td>
                          <% } %>
                        </tr>
              <%     } 
                 } %>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </div>
</div>

<script>
const notesInputs = document.querySelectorAll(".notes-input");
notesInputs.forEach(input => {
    input.addEventListener("keyup", e => {
        const multiplier = +input.dataset.multiplier;
        const valueField = document.getElementById(input.dataset.valueField);
        valueField.value = multiplier * (+input.value || 0);
        updateTotal();
    });
});

function updateTotal() {
    let total = 0;
    document.querySelectorAll(".notes-value").forEach(val => {
        total += +val.value || 0;
    });
    document.getElementById("total").value = total;
}
</script>

</body>
</html>

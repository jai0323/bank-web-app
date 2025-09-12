<%@page import="com.banking.beans.Cashinhand"%>
<%@page import="com.banking.beans.Employee"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<title>Cash Exchange</title>
<style>
    body { background-color: #f8f9fa; }
    .note-box {
        background: #ffffff;
        border: 1px solid #dee2e6;
        border-radius: 8px;
        padding: 10px;
        text-align: center;
    }
    .note-box label { font-weight: bold; display:block; }
    .total-box {
        background: #f1f3f5;
        border-radius: 8px;
        padding: 12px;
        font-size: 1.2rem;
        font-weight: bold;
        text-align: center;
    }
</style>
</head>
<body>

<%
    Cashinhand c = (Cashinhand) request.getAttribute("cashinhand");
    Employee emp = (Employee) session.getAttribute("employee");
%>
<!-- Top Navbar -->
<nav class="navbar navbar-expand-sm bg-primary navbar-dark px-3">
    <a class="navbar-brand" href="#"><img src="images/bank_logo.png" style="width:50px;"></a>
    <h3><a class="navbar-brand" href="#">FAST MONEY</a></h3>
    <span class="ms-auto bg-light p-2 rounded">
        <%= emp.getName() %>
    </span>
</nav>

<!-- Menu Navbar -->
<nav class="navbar navbar-expand-sm bg-primary">
  <ul class="navbar-nav me-auto ms-3">
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=cashier_home">Home</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=customer_details">Account Details</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=goto_exchange">Exchange</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=transaction">Transactions</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=atm_eod">ATM</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="MainController?task=bna_eod">BNA</a></li>
    <li class="nav-item"><a class="nav-link text-white" href="officer_password.jsp">Change Password</a></li>
  </ul>
  <span class="bg-light text-dark p-2 mx-2 rounded">
      Branch Balance: 
      <b class="<%= c.getStatus()==1 ? "text-success" : "text-danger" %>">Rs. <%= c.getBalance() %></b>
      &nbsp;<a href="MainController?task=logout_officer" class="btn btn-warning btn-sm">Logout</a>
  </span>
</nav>

<div class="container mt-4">

    <!-- Cash in Hand -->
    <div class="card shadow-sm mb-4">
        <div class="card-header bg-primary text-white">Cash in Hand</div>
        <div class="card-body table-responsive">
            <table class="table table-bordered table-striped text-center mb-0">
                <thead>
                    <tr>
                        <th>Balance</th>
                        <th>2000</th><th>500</th><th>200</th><th>100</th>
                        <th>50</th><th>20</th><th>10</th><th>5</th><th>1</th>
                        <th>10 coins</th><th>5 coins</th><th>1 coins</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><%=c.getBalance()%></td>
                        <td><%=c.getN2000()%></td>
                        <td><%=c.getN500()%></td>
                        <td><%=c.getN200()%></td>
                        <td><%=c.getN100()%></td>
                        <td><%=c.getN50()%></td>
                        <td><%=c.getN20()%></td>
                        <td><%=c.getN10()%></td>
                        <td><%=c.getN5()%></td>
                        <td><%=c.getN1()%></td>
                        <td><%=c.getC10()%></td>
                        <td><%=c.getC5()%></td>
                        <td><%=c.getC1()%></td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>

    <div class="row">
        <!-- Received -->
        <div class="col-lg-6 mb-4">
            <div class="card shadow-sm h-100">
                <div class="card-header bg-success text-white">Received</div>
                <div class="card-body">
                    <form id="received-form">
                        <div class="mb-3">
                            <label>Amount:</label>
                            <input type="text" class="form-control" id="amount" name="amount" placeholder="Enter Amount">
                        </div>

                        <h6>Notes</h6>
                        <div class="row g-2">
                            <% int[] notes = {2000,500,200,100,50,20,10,5,1}; %>
                            <% for(int n : notes) { %>
                                <div class="col-6">
                                    <div class="note-box">
                                        <label><%=n%></label>
                                        <input type="number" class="form-control notes" id="<%=n%>_notes" value="0">
                                        <small id="<%=n%>_val">0</small>
                                    </div>
                                </div>
                            <% } %>
                        </div>

                        <h6 class="mt-3">Coins</h6>
                        <div class="row g-2">
                            <% int[] coins = {10,5,1}; %>
                            <% for(int c_ : coins) { %>
                                <div class="col-4">
                                    <div class="note-box">
                                        <label><%=c_%> coins</label>
                                        <input type="number" class="form-control notes" id="c<%=c_%>" value="0">
                                        <small id="c<%=c_%>_val">0</small>
                                    </div>
                                </div>
                            <% } %>
                        </div>

                        <div class="mt-3 total-box">
                            Total Received: <input type="number" class="form-control text-center" id="received" readonly>
                        </div>

                        <button class="btn btn-primary mt-3 w-100" type="submit">Exchange</button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Return -->
        <div class="col-lg-6 mb-4">
            <div class="card shadow-sm h-100">
                <div class="card-header bg-danger text-white">Return</div>
                <div class="card-body">
                    <form id="return-form">
                        <h6>Notes</h6>
                        <div class="row g-2">
                            <% for(int n : notes) { %>
                                <div class="col-6">
                                    <div class="note-box">
                                        <label><%=n%></label>
                                        <input type="number" class="form-control note" id="n<%=n%>" value="0">
                                        <small id="<%=n%>_val_r">0</small>
                                    </div>
                                </div>
                            <% } %>
                        </div>

                        <h6 class="mt-3">Coins</h6>
                        <div class="row g-2">
                            <% for(int c_ : coins) { %>
                                <div class="col-4">
                                    <div class="note-box">
                                        <label><%=c_%> coins</label>
                                        <input type="number" class="form-control note" id="c_<%=c_%>" value="0">
                                        <small id="c<%=c_%>val_r">0</small>
                                    </div>
                                </div>
                            <% } %>
                        </div>

                        <div class="mt-3 total-box">
                            Total Return: <input type="number" class="form-control text-center" id="amt_return" readonly>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

</div>

<script src="exchange.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

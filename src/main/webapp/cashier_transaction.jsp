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
<nav class="navbar navbar-expand-sm  bg-primary navbar-dark ">
   <a class="navbar-brand" href="#">
    <img src="images/bank_logo.png" alt="Logo" style="width:50px;">
  </a>
  <h3 class="mr-4 pr-4"><a class="navbar-brand" href="#">FAST MONEY</a></h3>
  <form class="form-inline ml-4 text-white pl-4" action="MainController" method="post">
	  <label class="ml-4 pl-4 ">Emp ID:</label>
	  <input type="text" class="form-control mx-4 "  name="emp_id">
	  <label for="pwd">Date:</label>
	  <input type="date" class="form-control mx-4" name="date">
	  <button type="submit" class="btn btn-success" name="task" value="searchTransaction">Submit</button>
	</form>
    <%
  Employee emp=(Employee)session.getAttribute("employee");
  Cashinhand c=(Cashinhand)request.getAttribute("cashinhand");
  
  %>
  <a href="#" class="rounded-circle bg-light" style="float: right;margin-left:auto;margin-right:0"> <h4>&nbsp;  <%=emp.getName() %>  &nbsp;</h4> </a>
  
</nav>

<nav class="navbar navbar-expand-sm bg-primary">

  <!-- Links -->
  <ul class="navbar-nav " style="margin-left:20px">
 <li class="nav-item">
      <a class="nav-link text-white " href="MainController?task=cashier_home">Home   &nbsp;&nbsp;|</a> 
    </li>
     <li class="nav-item">
      <a class="nav-link text-white" href="MainController?task=customer_details">Account Details &nbsp;&nbsp;|</a>
    </li>
    <li class="nav-item">
      <a class="nav-link text-white" href="MainController?task=goto_exchange">Exchange &nbsp;&nbsp;|</a>
    </li>
    <li class="nav-item">
      <a class="nav-link text-white" href="MainController?task=transaction">Transactions &nbsp;&nbsp;|</a>
    </li>
    <li class="nav-item">
      <a class="nav-link text-white" href="MainController?task=atm_eod">ATM &nbsp;&nbsp;|</a>
    </li>
    <li class="nav-item">
      <a class="nav-link text-white" href="MainController?task=bna_eod">BNA &nbsp;&nbsp;|</a>
    </li>
     <li class="nav-item">
      <a class="nav-link text-white" href="officer_password.jsp">Change Password  </a>
    </li>

  </ul>
   <span style="float: right;margin-left:auto;margin-right:0">
  <%if(c.getStatus()==0) {%>
    <b> Branch Balance=</b><b class="text-danger"> Rs.  <%=c.getBalance() %></b>&nbsp;
    <%}
    else {%>
     <b> Branch Balance=</b><b class="text-success"> Rs.  <%=c.getBalance() %></b>&nbsp;
     <%} %>
   <a href="MainController?task=logout_officer" class="btn btn-success bg-warning border border-danger " > Logout </a>
   </span>
</nav>

<br>

<%
 String message=(String)request.getAttribute("message");
 if(message!=null)
 {
	 %>
	    <div class="col-sm-12">
	   	<div class="alert alert-info alert-dismissible fade show" style="width:50%;margin-left: 25%; " >
		 <button type="button" class="close" data-dismiss="alert">&times;</button>
		 <strong><%=message %></strong>
		</div>
		</div>
			 
	 <% 
 }
 %>
	<div class="container-fluid">
	
	<h4>Cash in Hand</h4>
	<table class="table">
		<thead>
			<tr>
				<th>Balance</th>
				<th>2000 notes</th>
				<th>500 notes</th>
				<th>200 notes</th>
				<th>100 notes</th>
				<th>50 notes</th>
				<th>20 notes</th>
				<th>10 notes</th>
				<th>5 notes</th>
				<th>1 notes</th>
				<th>10 coins</th>
				<th>5 coins</th>
				<th>1 coins</th>
				</tr>
		</thead>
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
	 </table>
	 
	<br>
	<h2>Transaction Report</h2>
	<table class="table">
		<thead>
			<tr>
				<th>Trans-ID</th>
				<th>Account</th>
				<th>Amount</th>
				<th>Date</th>
				<th>2000 notes</th>
				<th>500 notes</th>
				<th>200 notes</th>
				<th>100 notes</th>
				<th>50 notes</th>
				<th>20 notes</th>
				<th>10 notes</th>
				<th>5 notes</th>
				<th>1 notes</th>
				<th>10 coins</th>
				<th>5 coins</th>
				<th>1 coins</th>
				</tr>
		</thead>
	
	
	 <%
	  List<Transaction> tt=(List<Transaction>)request.getAttribute("tt");
	  if(tt!=null && tt.size()!=0)
	  { for(Transaction t:tt)
	  {  
	  %>   <tr style="width:100%">
		        <td><%=t.getTran_id() %>
		        <%if(t.getSender().equals(emp.getBranchCode()+":BY CASH")){ %>
		        <td><%=t.getReceiver().split(":")[0]%></td>
		        <td class="text-success"><%=t.getAmount() %></td>
		        <%} 
		        else {%>
		        <td><%=t.getSender().split(":")[0] %></td>
		        <td class="text-danger"><%=t.getAmount() %></td>
		        <%} %>
		         <td><%=t.getDot().split(" ")[0]%></td>
		         <td><%=t.getN2000() %></td>
		         <td><%=t.getN500() %></td>
		         <td><%=t.getN200() %></td>
		         <td><%=t.getN100() %></td>
		         <td><%=t.getN50()%></td>
		         <td><%=t.getN20() %></td>
		         <td><%=t.getN10() %></td>
		         <td><%=t.getN5() %></td>
		         <td><%=t.getN1() %></td>
		         <td><%=t.getC10()%></td>
		         <td><%=t.getC5() %></td>
		         <td><%=t.getC1() %></td>
		         
		      </tr>
		      
	      <%	
	  }
		 }
		 %>
	</table>
</div>

</body>
</html>
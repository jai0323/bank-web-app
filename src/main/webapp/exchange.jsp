<%@page import="com.banking.beans.Cashinhand"%>
<%@page import="com.banking.beans.Employee"%>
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
<title>Change Password</title>
</head>
<body>
<nav class="navbar navbar-expand-sm  bg-primary navbar-dark ">
   <a class="navbar-brand" href="#">
    <img src="images/bank_logo.png" alt="Logo" style="width:50px;">
  </a>
  <h3><a class="navbar-brand" href="#">FAST MONEY</a></h3>
      <%
      Cashinhand c =(Cashinhand)request.getAttribute("cashinhand");
      Employee emp=(Employee)session.getAttribute("employee");
      String task; 
      if(emp.getPost().equalsIgnoreCase("Manager"))
    	  task="manager_home";
      else if(emp.getPost().equalsIgnoreCase("officer"))
    	  task="officer_home";
      else
    	  task="cashier_home";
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
   <a href="MainController?task=logout_officer" class="btn btn-success bg-warning border border-danger " style="float: right;margin-left:auto;margin-right:0"> Logout </a>
</nav>

<br>
<% String message=(String)request.getAttribute("message"); 
if(message!=null && message.length()!=0)
{%>
 <div class="col-sm-12">
	   	<div class="alert alert-info alert-dismissible fade show" style="width:50%;margin-left: 25%; " >
		  <button type="button" class="close" data-dismiss="alert">&times;</button>
		  <strong><%=message %></strong>
		</div>
		</div>
<%} %>
<div class="container">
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
	 
  <div class="row center">
    
    <div class="col-sm-12">
      <div class="mx-auto border border-light rounded-lg shadow-lg p-4 mb-4 bg-white" style="width:40%">
      <h3>Exchange</h3><hr>
			<form action="MainController" method="post" id="form" >
			  <div class="form-group">
			    <h4><label for="pwd">Received</label></h4>
			    </div>
			  <div class="form-group">
			    <label for="pwd">Amount:</label>
			    <input type="text" class="form-control" placeholder="Enter Amount" id="amount" name="amount" required="required">
			  </div>
			  <label for="pwd">Notes:</label>
			  <div>
				  <label >2000 * </label>
				  <input type="number" style="width:100px;border-color:lightgrey"  name ="n2000" id="2_thousand_notes" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="notes" name ="" id="2_thousand_val">	  
				</div>
			  <div>
				  <label >500 * </label>&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="n500" id="5_hundred_notes" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="notes" name ="" id="5_hundred_val">	  
				</div>
			  <div>
				  <label >200  * </label>&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="n200" id="2_hundred_notes" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="notes" name ="" id="2_hundred_val">	  
				</div>
			  <div>
				  <label >100  * </label>&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name =n100 id="1_hundred_notes" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="notes" name ="" id="1_hundred_val">	  
				</div>
			  <div>
				  <label >50   * </label>&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey"  name ="n50" id="fifty_notes" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="notes" name ="" id="fifty_val">	  
				</div>
			  <div>
				  <label >20   * </label>&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="n20" id="twenty_notes" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="notes"  name ="" id="twenty_val">	  
				</div>
			  <div>
				  <label >10   * </label>&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="n10" id="ten_notes" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="notes"  name ="" id="ten_val">	  
				</div>
			  <div>
				  <label >5    * </label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="n5" id="five_notes" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="notes"  name ="" id="five_val">	  
				</div>
			  <div>
				  <label >1    * </label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="n1" id="one_notes" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="notes"  name ="" id="one_val">	  
				</div>
				<label for="pwd">Coins:</label>
				<div>
				  <label >10   * </label>&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="c10" id="c10" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="notes"  name ="" id="c10_val">	  
				</div>
			  <div>
				  <label >5    * </label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="c5" id="c5" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="notes"  name ="" id="c5_val">	  
				</div>
			  <div>
				  <label >1    * </label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="c1" id="c1" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="notes"  name ="" id="c1_val">	  
				</div>
			  <div>
			  
				  <label >Total = </label>&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:300px;border-color:lightgrey" name ="received" id="received">
				  	  
				</div>
				<br>
				
				<div class="form-group">
			    <h4><label for="pwd">Return</label></h4>
			    </div>
			  <label for="pwd">Notes:</label>
			  <div>
				  <label >2000 * </label>
				  <input type="number" style="width:100px;border-color:lightgrey"  name ="n_2000" id="n2000" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="note" name ="" id="2000_val">	  
				</div>
			  <div>
				  <label >500 * </label>&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="n_500" id="n500" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="note" name ="" id="500_val">	  
				</div>
			  <div>
				  <label >200  * </label>&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="n_200" id="n200" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="note" name ="" id="200_val">	  
				</div>
			  <div>
				  <label >100  * </label>&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name =n_100 id="n100" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="note" name ="" id="100_val">	  
				</div>
			  <div>
				  <label >50   * </label>&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey"  name ="n_50" id="n50" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="note" name ="" id="50_val">	  
				</div>
			  <div>
				  <label >20   * </label>&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="n_20" id="n20" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="note"  name ="" id="20_val">	  
				</div>
			  <div>
				  <label >10   * </label>&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="n_10" id="n10" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="note"  name ="" id="10_val">	  
				</div>
			  <div>
				  <label >5    * </label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="n_5" id="n5" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="note"  name ="" id="5_val">	  
				</div>
			  <div>
				  <label >1    * </label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="n_1" id="n1" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="note"  name ="" id="1_val">	  
				</div>
				<label for="pwd">Coins:</label>
				<div>
				  <label >10   * </label>&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="c_10" id="c_10" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="note"  name ="" id="c10val">	  
				</div>
			  <div>
				  <label >5    * </label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="c_5" id="c_5" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="note"  name ="" id="c5val">	  
				</div>
			  <div>
				  <label >1    * </label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:100px;border-color:lightgrey" name ="c_1" id="c_1" value="0">
				  <label> = </label>
				  <input type="number" style="width:200px;border-color:lightgrey" class="note"  name ="" id="c1val">	  
				</div>
			  <div>
			  
				  <label >Total = </label>&nbsp;&nbsp;&nbsp;&nbsp;
				  <input type="number" style="width:300px;border-color:lightgrey" name ="amt_return" id="amt_return">
				  	  
				</div>
				<br>
			
				
			  <input type="hidden" class="form-control" placeholder="Enter Amount" id="amount" name="branchCode" value="<%=emp.getBranchCode() %>" required="required">
			  
			  <button type="submit" class="btn btn-primary" name="task" value="exchange">Exchange</button>
			 		
			</form>
       </div>  

    </div>    
   </div>
   </div>
   <script src="exchange.js"></script>
</body>
</html>
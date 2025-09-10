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
<title>BNA</title>
</head>
<body>
<nav class="navbar navbar-expand-sm  bg-primary navbar-dark ">
   <a class="navbar-brand" href="#">
    <img src="images/bank_logo.png" alt="Logo" style="width:50px;">
  </a>
  <h3><a class="navbar-brand" href="#">FAST MONEY</a></h3>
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
Bna_eod atm=(Bna_eod)request.getAttribute("bna");
 
 %>
 <div class="container">
 <form class="" action="MainController" method="post">
    <table>
    	<tr>
		    <td>
		    	<div class="form-inline m-2">
	 				<label  class="px-4">Account :</label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
	   				<input type="text" class="form-control" name="acc_no" id="acc_no" required="required" value="BNA:<%=atm.getBranchCode()%>">
 				</div>
		    </td>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Opening Bal Amt :</label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
				    <input type="number" class="form-control" name="opening_bal" id="opening_bal" required="required"value="<%=atm.getOpening_bal()%>">
			 	</div>
		    </td>
	    </tr>
	    <tr>
		    <td>
		       <div class="form-inline m-2">
	 				<label  class="px-4">BNA Replenished Amt :</label>
				    <input type="number" class="form-control" name="replenished" id="replenished" required="required" value="<%=atm.getCur_bal()-atm.getOpening_bal()%>">
			   </div>
		    </td>
		    <td>
		     <div class="form-inline m-2">
			 	<label  class="px-4">Rem Cassettes 2000 :</label>&nbsp;
			    <input type="number" class="form-control" name="r2000" id="r2000" required="required" value="<%=atm.getN2000()%>">
		 	</div>		     
		    </td>
	    </tr>
	    <tr>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Rem Cassettes 500 :</label>&nbsp;
				    <input type="number" class="form-control" name="r500" id="r500" required="required" value="<%=atm.getN500()%>">
		 	   </div>
		    </td>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Rem Cassettes 200 :</label>&nbsp;&nbsp;&nbsp;
				    <input type="number" class="form-control" name="r200" id="r200" required="required" value="<%=atm.getN200()%>">
			 	</div>
		    </td>
	    </tr>
	    <tr>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Rem Cassettes 100 :</label>&nbsp;
				    <input type="number" class="form-control" name="r100" id="r100" required="required" value="<%=atm.getN100()%>">
			 	</div>
		    </td>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Rem Cassettes 50 :</label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
				    <input type="number" class="form-control" name="r50" id="r50" required="required" value="<%=atm.getN50()%>">
			 	</div>
		    </td>
	    </tr>
	    <tr>
	    <td>
	    	<div class="form-inline m-2">
		 	<label  class="px-4">Drawing Power :</label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
		    <input type="number" class="form-control" name="drawingPower" id="drawingPower" required="required" value="100000">
	 	</div>
	    </td>
	    </tr>
	    
    </table>
 	<hr>
 	    <table>
    	<tr>
		    <td>
		    	<div class="form-inline m-2">
	 				<label  class="px-4">Rem Phys Cash 2000 :</label>
	   				<input type="text" class="form-control" name="n2000" id="n2000" required="required">
 				</div>
		    </td>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Rem Phys Cash 500 :</label>&nbsp;
				    <input type="number" class="form-control" name="n500" id="n500" required="required">
			 	</div>
		    </td>
	    </tr>
	    <tr>
		    <td>
		       <div class="form-inline m-2">
	 				<label  class="px-4">Rem Phys Cash 200 :</label>&nbsp;&nbsp;
				    <input type="number" class="form-control" name="n200" id="n200" required="required">
			   </div>
		    </td>
		    <td>
		     <div class="form-inline m-2">
			 	<label  class="px-4">Rem Phys Cash 100 :</label>&nbsp;
			    <input type="number" class="form-control" name="n100" id="n100" required="required">
		 	</div>		     
		    </td>
	    </tr>
	    <tr>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Rem Phys Cash 50:</label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
				    <input type="number" class="form-control" name="n50" id="n50" required="required">
		 	   </div>
		    </td>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Rem Phys Cash Total:</label>
				    <input type="number" class="form-control" name="addTotal" id="addTotal" required="required">
			 	</div>
		    </td>
	    </tr>
	    
	    
    </table>
    <hr>
 	 <table>
    	<tr>
		    <td>
		    	<div class="form-inline m-2">
	 				<label  class="px-4">BNA Dispense:</label>
	   				<input type="text" class="form-control" name="dispense" id="dispense" required="required">
 				</div>
		    </td>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Net Closing Bal :</label>
				    <input type="number" class="form-control" name="closing_bal" id="closing_bal" required="required">
			 	</div>
		    </td>
	    </tr>
	    	    
    </table>
    <br>
  <div class="m-2 px-4 "><button type="submit" class="btn btn-primary px-4" name="task" value="bna">Submit</button></div>
  <br><br>
</form>
  <script src="bna_eod.js"></script>
 </div>
</body>
</html>
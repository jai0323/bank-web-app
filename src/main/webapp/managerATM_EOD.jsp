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
<title>ATM</title>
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
 Pending_atm_eod atm=(Pending_atm_eod)request.getAttribute("atm");
     if(atm!=null){
 %>
 <div class="container">
 <form class="" action="MainController" method="post">
    <table>
    	<tr>
		    <td>
		    	<div class="form-inline m-2">
	 				<label  class="px-4">Account :</label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
	   				<input type="text" class="form-control" name="acc_no" id="acc_no" required="required" value="<%=atm.getBranchCode()%>:ATM" disabled>
 				<input type="hidden" name="acc_no" value="<%=atm.getBranchCode()%>">
 				</div>
		    </td>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Opening Bal Amt :</label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
				    <input type="number" class="form-control"  required="required"value="<%=atm.getOpening_bal()%>" disabled>
				    <input type="hidden" name="opening_bal" id="opening_bal" value="<%=atm.getOpening_bal()%>">
			 	</div>
		    </td>
	    </tr>
	    <tr>
		    <td>
		       <div class="form-inline m-2">
	 				<label  class="px-4">AMT Dispense Amt :</label>
				    <input type="number" class="form-control"  id="dispense" required="required" value="<%=atm.getDispense()%>" disabled>
			   <input type="hidden" name="dispense" value="<%=atm.getDispense()%>">
			   </div>
		    </td>
		    <td>
		     <div class="form-inline m-2">
			 	<label  class="px-4">Rem Cassettes 2000 :</label>&nbsp;
			    <input type="number" class="form-control"  id="r2000" required="required" value="<%=atm.getR2000()%>" disabled>
		 	<input type="hidden" name="r2000" value="<%=atm.getR2000()%>">
		 	</div>		     
		    </td>
	    </tr>
	    <tr>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Rem Cassettes 500 :</label>&nbsp;
				    <input type="number" class="form-control"  id="r500" required="required" value="<%=atm.getR500()%>" disabled>
		 	   <input type="hidden" name="r500"  value="<%=atm.getR500()%>">
		 	   </div>
		    </td>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Rem Cassettes 200 :</label>&nbsp;&nbsp;&nbsp;
				    <input type="number" class="form-control"  id="r200" required="required" value="<%=atm.getR200()%>" disabled>
			 	<input type="hidden" name="r200" value="<%=atm.getR200()%>">
			 	</div>
		    </td>
	    </tr>
	    <tr>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Rem Cassettes 100 :</label>&nbsp;
				    <input type="number" class="form-control"  id="r100" required="required" value="<%=atm.getR100()%>" disabled>
			 	<input type="hidden" name="r100" value="<%=atm.getR100()%>">
			 	</div>
		    </td>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Rem Cassettes 50 :</label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
				    <input type="number" class="form-control"  id="r50" required="required" value="<%=atm.getR50()%>"disabled>
			 	<input type="hidden" name="r50" value="<%=atm.getR50()%>"  >
			 	</div>
		    </td>
	    </tr>
	    <tr>
	    <td>
	    	<div class="form-inline m-2">
		 	<label  class="px-4">Drawing Power :</label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
		    <input type="number" class="form-control" name="drawingPower" id="drawingPower" required="required" value="100000" disabled>
	 	
	 	</div>
	    </td>
	    </tr>
	    
    </table>
 	<hr>
 	    <table>
    	<tr>
		    <td>
		    	<div class="form-inline m-2">
	 				<label  class="px-4">Add Phys Cash 2000 :</label>
	   				<input type="text" class="form-control"  id="n2000" required="required" value="<%=atm.getN2000()%>" disabled>
 				<input type="hidden" name="n2000" value="<%=atm.getN2000()%>" >
 				</div>
		    </td>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Add Phys Cash 500 :</label>&nbsp;
				    <input type="number" class="form-control"  id="n500" required="required" value="<%=atm.getN500()%>" disabled>
			 	<input type="hidden" name="n500" value="<%=atm.getN500()%>">
			 	</div>
		    </td>
	    </tr>
	    <tr>
		    <td>
		       <div class="form-inline m-2">
	 				<label  class="px-4">Add Phys Cash 200 :</label>&nbsp;&nbsp;
				    <input type="number" class="form-control"  id="n200" required="required" value="<%=atm.getN200()%>" disabled>
			 <input type="hidden" name="n200" value="<%=atm.getN200()%>">
			   </div>
		    </td>
		    <td>
		     <div class="form-inline m-2">
			 	<label  class="px-4">Add Phys Cash 100 :</label>&nbsp;
			<input type="hidden" name="n100" value="<%=atm.getN100()%>">    <input type="number" class="form-control"  id="n100" required="required" value="<%=atm.getN100()%>" disabled>
		 	</div>		     
		    </td>
	    </tr>
	    <tr>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Add Phys Cash 50:</label>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
				    <input type="number" class="form-control"  id="n50" required="required" value="<%=atm.getN50()%>" disabled>
		 	   <input type="hidden" name="n50" value="<%=atm.getN50()%>">
		 	   </div>
		    </td>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Add Phys Cash Total:</label>
				    <input type="number" class="form-control"  id="addTotal" required="required" value="<%=atm.getReplenished()%>" disabled>
			 	<input type="hidden" name="addTotal" value="<%=atm.getReplenished()%>">
			 	</div>
		    </td>
	    </tr>
	    
	    
    </table>
    <hr>
 	 <table>
    	<tr>
		    <td>
		    	<div class="form-inline m-2">
	 				<label  class="px-4">ATM Replenished :</label>
	   				<input type="text" class="form-control"  id="replenished" required="required" value="<%=atm.getReplenished()%>" disabled>
 				<input type="hidden" name="replenished" value="<%=atm.getReplenished()%>"  >
 				</div>
		    </td>
		    <td>
		    	<div class="form-inline m-2">
				 	<label  class="px-4">Net Closing Bal :</label>
				    <input type="number" class="form-control"  id="closing_bal" required="required" value="<%=atm.getReplenished()+atm.getOpening_bal()-atm.getDispense()%>" disabled>
			 	<input type="hidden" name="closing_bal" value="<%=atm.getReplenished()+atm.getOpening_bal()-atm.getDispense()%>" >
			 	</div>
		    </td>
	    </tr>			 	
    </table>
    <br>
     <input type="hidden" class="form-control" name="emp_id" id=""  value="<%=atm.getEmp_id()%>">
  <div class="m-2 px-4 "><button type="submit" class="btn btn-primary px-4" name="task" value="managerVerifyATM">Verify</button></div>
  <br><br>
</form>
<%} %>
  <script src="atm_eod.js"></script>
 </div>
</body>
</html>
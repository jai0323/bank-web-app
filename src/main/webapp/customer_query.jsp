<%@page import="org.hibernate.query.criteria.internal.expression.function.CurrentDateFunction"%>
<%@page import="java.util.Date"%>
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
<title>Account Statement</title>

<style>
/* Query Card */
.query-card {
    background: linear-gradient(135deg, #006FFF 0%, #1FB3FF 100%);
    color: #fff;
    border-radius: 15px;
    padding: 30px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.2);
}

/* Labels */
.query-card label {
    font-weight: 600;
}

/* Button */
.btn-query {
    background: #ffc107;
    color: #1e3c72;
    font-weight: 600;
    border-radius: 5px;
}

/* Table */
.table-striped tbody tr:nth-of-type(odd) {
    background-color: rgba(30, 60, 114, 0.05);
}
.table thead th {
    background-color: #006FFF;
    color: #fff;
}
</style>

</head>
<body>

<%
User customer=(User)session.getAttribute("user");
%>

<!-- Navbar -->
<nav class="navbar navbar-expand-sm bg-primary navbar-dark ">
   <a class="navbar-brand" href="#">
    <img src="images/bank_logo.png" alt="Logo" style="width:50px;">
  </a>
  <h3><a class="navbar-brand" href="#">FAST MONEY</a></h3>
  <a href="#" class="text-light" style="float: right;margin-left:auto;margin-right:0"> 
    <h4>&nbsp;  Customer  &nbsp;</h4> 
  </a>
</nav>

<nav class="navbar navbar-expand-sm bg-primary">
  <ul class="navbar-nav " style="margin-left:20px">
    <li class="nav-item">
      <a class="nav-link text-white " href="customer_welcome.jsp">Home   &nbsp;&nbsp;|</a> 
    </li>
     <li class="nav-item">
      <a class="nav-link text-white" href="MainController?task=transferPage">Pay   &nbsp;&nbsp;|</a>
    </li>
     <li class="nav-item">
      <a class="nav-link text-white" href="MainController?task=myAccountDetails">Account   &nbsp;&nbsp;|</a>
    </li>
   
     <li class="nav-item"><a class="nav-link text-white" href="MainController?task=changepassword">Change Password  </a></li>
  </ul>
  <a href="MainController?task=logout_user" class="btn btn-success bg-warning border border-danger " style="float: right;margin-left:auto;margin-right:0"> Logout </a>
</nav>

<br>

<% String message=request.getParameter("message"); 
if(message!=null && message.length()!=0) { %>
<div class="col-sm-12">
  <div class="alert alert-info alert-dismissible fade show" style="width:50%;margin-left: 25%; " >
    <button type="button" class="close" data-dismiss="alert">&times;</button>
    <strong><%=message %></strong>
  </div>
</div>
<% } %>

<!-- Query Form -->
<div class="container mt-4">
 <div class="col-sm-7 mx-auto">
      <div class="query-card">
      <h3 class="mb-3">Ask Your Query</h3><hr style="border-color: rgba(255,255,255,0.5);">
      
      <form action="MainController" method="post">
         <div class="form-group">
             <label>Category:</label>
             <select class="form-control" id="sel1" name="category">
                <option>Other person did not receive the money</option>
                <option>Problem in making payments</option>
                <option>Error occurred but amount was deducted</option>
                <option>Problem in Changing the password</option>
                <option>Account details related issue</option>     
             </select>
         </div>
         <div class="form-group">
             <label>Details:</label>
             <textarea rows="5" cols="4" class="form-control" placeholder="Write the Query" id="query" name="query"></textarea> 
         </div>
         <button type="submit" class="btn btn-query btn-block" name="task" value="customer_query">Send</button>
      </form>
      </div> 
  </div>
</div>

<br>

<!-- Query Report Table -->
<div class="container">
  <h2>Query Report</h2> 
  <div class="table-responsive">        
      <table class="table table-striped table-bordered">
          <thead>
            <tr>
              <th>Query ID</th>
              <th>Account</th>
              <th>Category</th>
              <th>Query</th>
              <th>Reply</th>
              <th>Action</th>
            </tr>
          </thead>
          <tbody>
            <%
            List<Query> query_report=(List<Query>)request.getAttribute("query_report");
            if(query_report!=null) {
                for(Query q:query_report) {
            %>
            <tr>
              <td><%=q.getQ_id() %></td>
              <td><%=q.getName() %></td>
              <td><%=q.getCategory() %></td>
              <td><%=q.getQuery() %></td>
              <td><%=q.getReply()%></td>
              <td>
                <a href="MainController?task=deleteQuery&qid=<%=q.getQ_id()%>" class="btn btn-success btn-sm">Resolved</a>
              </td>
            </tr>
            <%
                }
            }
            %>
          </tbody>
      </table>
  </div>
</div>

</body>
</html>

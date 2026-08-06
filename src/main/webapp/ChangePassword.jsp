<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.EmployeeClass"%>

<%
EmployeeClass employee =
        (EmployeeClass) session.getAttribute("Employee");

if(employee == null){
    response.sendRedirect("login.jsp");
    return;
}

String error = (String) request.getAttribute("error");
%>


<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Change Password | HRMS</title>


<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">


<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">


<style>

body{

background:#f4f7fc;
font-family:'Segoe UI',sans-serif;

}


.password-box{

width:420px;

background:white;

padding:40px;

border-radius:20px;

box-shadow:0 15px 35px rgba(0,0,0,.1);

}



.icon{

width:80px;
height:80px;

background:#0d6efd;
color:white;

border-radius:50%;

display:flex;
align-items:center;
justify-content:center;

font-size:35px;

margin:auto;

}



.form-control{

height:50px;

border-radius:12px;

}



.btn{

height:48px;

border-radius:12px;

font-weight:600;

}



</style>


</head>


<body>


<div class="container vh-100 d-flex justify-content-center align-items-center">


<div class="password-box">



<div class="text-center mb-4">


<div class="icon mb-3">

<i class="bi bi-key-fill"></i>

</div>


<h3 class="fw-bold">

Change Password

</h3>


<p class="text-muted">

Create your new password

</p>


</div>




<% if(error != null){ %>

<div class="alert alert-danger text-center">

<i class="bi bi-exclamation-triangle"></i>

<%= error %>

</div>

<% } %>





<form action="changePassword" method="post">


<div class="mb-4">


<label class="form-label fw-semibold">

New Password

</label>


<input

type="password"

name="newPassword"

class="form-control"

placeholder="Enter new password"

required>


</div>



<button

type="submit"

class="btn btn-primary w-100">


<i class="bi bi-check-circle"></i>

Update Password


</button>



</form>



</div>


</div>



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>


</body>

</html>
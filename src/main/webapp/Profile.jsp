<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.EmployeeClass"%>

<%
EmployeeClass profile =
        (EmployeeClass) session.getAttribute("Employee");

if(profile == null){
    response.sendRedirect("Dashboard");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>My Profile | HRMS</title>


<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">


<style>


*{
margin:0;
padding:0;
box-sizing:border-box;
}


body{

background:#f4f7fc;
font-family:'Segoe UI',sans-serif;
padding-top:90px;

}


/* Card */

.profile-card{

background:#ffffff;
border:none;
border-radius:25px;
overflow:hidden;
box-shadow:0 15px 40px rgba(0,0,0,.08);

}


/* Header */

.profile-header{

background:linear-gradient(135deg,#0d6efd,#6610f2);
padding:45px 30px;
text-align:center;
color:white;

}


.avatar{

width:120px;
height:120px;
border-radius:50%;
background:white;
color:#0d6efd;

display:flex;
align-items:center;
justify-content:center;

font-size:60px;

margin:auto;
margin-bottom:20px;

box-shadow:0 10px 25px rgba(0,0,0,.15);

}



.profile-header h3{

font-size:28px;
font-weight:700;

}



.profile-header p{

font-size:16px;
opacity:.9;

}


/* Body */

.profile-body{

padding:45px;

}


/* Label */

.form-label{

font-weight:700;
color:#343a40;

}



/* Input */

.form-control{

height:50px;

border-radius:12px;

border:1px solid #dee2e6;

padding-left:15px;

}



.form-control:focus{

box-shadow:0 0 0 3px rgba(13,110,253,.15);

border-color:#0d6efd;

}



.readonly{

background:#f8f9fa;

color:#6c757d;

}


/* Buttons */


.btn{

border-radius:12px;

padding:12px 25px;

font-weight:600;

transition:.3s;

}



.btn-primary{

background:#0d6efd;

border:none;

}



.btn-primary:hover{

transform:translateY(-2px);

box-shadow:0 8px 20px rgba(13,110,253,.3);

}



.btn-warning:hover{

transform:translateY(-2px);

}



/* Responsive */


@media(max-width:768px){

.profile-body{

padding:25px;

}

.profile-header{

padding:35px 20px;

}

}



</style>


</head>



<body>


<%
request.setAttribute("activePage", "Profile");
%>

<%@ include file="NavFoot/Navbar.jsp" %>



<div class="container">


<div class="row justify-content-center">


<div class="col-lg-8">


<div class="profile-card">



<div class="profile-header">


<div class="avatar">

<i class="bi bi-person-fill"></i>

</div>


<h3>

<%= profile.getName() %>

</h3>


<p class="mb-0">

<i class="bi bi-person-badge"></i>

<%= profile.getRole() %>

</p>


</div>





<div class="profile-body">



<form action="profile" method="post">


<input
type="hidden"
name="id"
value="<%= profile.getId() %>">



<div class="row g-4">



<div class="col-md-6">


<label class="form-label">

<i class="bi bi-person-vcard"></i>
Employee ID

</label>


<input

type="text"

class="form-control readonly"

value="<%= profile.getEmpid() %>"

readonly>


</div>





<div class="col-md-6">


<label class="form-label">

<i class="bi bi-person"></i>
Full Name

</label>


<input

type="text"

name="name"

class="form-control"

value="<%= profile.getName() %>"

required>


</div>





<div class="col-md-6">


<label class="form-label">

<i class="bi bi-envelope"></i>
Email

</label>


<input

type="email"

name="email"

class="form-control"

value="<%= profile.getEmail() %>"

required>


</div>





<div class="col-md-6">


<label class="form-label">

<i class="bi bi-building"></i>
Department

</label>


<input

type="text"

name="department"

class="form-control readonly"

value="<%= profile.getDepartment() %>"

required>


</div>





<div class="col-md-6">


<label class="form-label">

<i class="bi bi-shield-check"></i>
Role

</label>


<input

type="text"

class="form-control readonly"

value="<%= profile.getRole() %>"

readonly>


</div>





<div class="col-md-6">


<label class="form-label">

<i class="bi bi-currency-rupee"></i>
Salary

</label>


<input

type="text"

class="form-control readonly"

value="₹ <%= String.format("%,.2f",profile.getSalary()) %>"

readonly>


</div>



</div>






<div class="mt-5 d-flex gap-3 flex-wrap justify-content-center">

<button
    type="submit"
    class="btn btn-warning text-white">

    <i class="bi bi-pencil-square"></i>
    Update Profile

</button>

<a href="ChangePassword.jsp" class="btn btn-warning text-white">

<i class="bi bi-key-fill"></i>
Change Password

</a>

</div>



</form>


</div>


</div>


</div>


</div>


</div>




<%@ include file="NavFoot/Footer.jsp" %>




<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>


</body>

</html>
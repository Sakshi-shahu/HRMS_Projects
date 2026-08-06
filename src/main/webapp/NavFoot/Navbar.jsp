<%@ page import="model.EmployeeClass" %>
<%@ page import="model.Role" %>

<%
EmployeeClass loginEmp  = (EmployeeClass) session.getAttribute("Employee");
%>
<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Navbar page</title>

<style>


/*================ NAVBAR ================*/

.navbar{

background:#ffffff;
padding:14px 0;
border-bottom:1px solid #e6edf5;
box-shadow:0 6px 18px rgba(0,0,0,.06);

}

.navbar-brand{

font-size:30px;
font-weight:700;
color:#0d6efd !important;
letter-spacing:.5px;

}

.navbar-brand i{

margin-right:8px;
font-size:28px;

}

.navbar-nav{

align-items:center;

}

.nav-item{

margin-left:8px;

}

.nav-link{

color:#495057 !important;
font-weight:600;
padding:10px 16px !important;
border-radius:10px;
transition:.3s;

}

.nav-link:hover{

background:#eef5ff;
color:#0d6efd !important;

}

.nav-link.active{

background:#0d6efd;
color:#fff !important;

}

.nav-link.text-danger{

background:#fff5f5;
color:#dc3545 !important;

}

.nav-link.text-danger:hover{

background:#dc3545;
color:#fff !important;

}

/*============= Mobile Menu =============*/

.offcanvas{

width:270px;

}

.offcanvas-header{

background:#0d6efd;
color:white;

}

.offcanvas-title{

font-weight:700;

}

.list-group-item{

border:none;
padding:15px 20px;
font-weight:600;
transition:.3s;

}

.list-group-item i{

margin-right:10px;

}

.list-group-item:hover{

background:#eef4ff;
color:#0d6efd;

}
</style>
</head>
<body>
<!-- ================= NAVBAR ================= -->


<nav class="navbar navbar-expand-lg bg-white shadow-sm fixed-top">


<div class="container">


<button
class="navbar-toggler border-0 shadow-none"
type="button"
data-bs-toggle="offcanvas"
data-bs-target="#menu">

<span class="navbar-toggler-icon"></span>

</button>



<a class="navbar-brand" href="#">HRMS</a>
<div class="collapse navbar-collapse">
<ul class="navbar-nav ms-auto fw-bold">
<li class="nav-item"><a class="nav-link <%= "Dashboard".equals(request.getAttribute("activePage")) ? "active" : "" %>"
href="Dashboard.jsp">Dashboard</a></li>
<li class="nav-item"><a class="nav-link <%= "Leave".equals(request.getAttribute("activePage"))?"active":"" %>"
href="Leave.jsp">Leave</a></li>
<li class="nav-item"><a class="nav-link <%="Document".equals(request.getAttribute("activePage"))?"active":"" %>"
 href="Document.jsp">Documents</a></li>


 <%
 if(loginEmp  != null && loginEmp .getRole() == Role.ADMIN){
 %>
<li class="nav-item"><a class="nav-link <%= "Employee".equals(request.getAttribute("activePage")) ? "active" : "" %>"
href="employee">Employees</a></li>
<%
}
%>

<%
if(loginEmp !=null && loginEmp .getRole()==Role.EMPLOYEE){

%>
<li class="nav-item"><a class="nav-link <%= "Profile".equals(request.getAttribute("activePage")) ? "active" : "" %>"
href="Profile.jsp">My Profile</a></li>

<%
}
%>
<li class="nav-item"><a class="nav-link text-danger" href="logout">Sign out</a></li>
</ul>
</div>
</div>
</nav>


<!-- Mobile Sidebar -->

<div
class="offcanvas offcanvas-start"
tabindex="-1"
id="sidebar">

<div class="o navbar-collapse">
             <ul class="navbar-nffcanvas-header">

<h5 class="offcanvas-title">

HRMS

</h5>

<button
type="button"
class="btn-close btn-close-white"
data-bs-dismiss="offcanvas">

</button>

</div>

<div class="offcanvas-body">

<div class="list-group list-group-flush">

<a href="#" class="list-group-item list-group-item-action">
Dashboard
</a>

<a href="#" class="list-group-item list-group-item-action">
Leave
</a>

<a href="#" class="list-group-item list-group-item-action">
Documents
</a>

<a href="#" class="list-group-item list-group-item-action">
Employees
</a>

<a href="logout" class="list-group-item list-group-item-action text-danger">
Sign out
</a>

</div>

</div>

</div>

</body>
</html>


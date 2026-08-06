<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="model.EmployeeClass"%>
<%@ page import="model.Role" %>

<%
EmployeeClass ss = (EmployeeClass) session.getAttribute("Employee");

if (ss == null) {
    response.sendRedirect("login.jsp");
    return;
}

List<EmployeeClass> employees =
(List<EmployeeClass>) request.getAttribute("employees");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Employees | HRMS</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
}

html{
scroll-behavior:smooth;
}

body{

background:#eef4ff;
font-family:'Segoe UI',sans-serif;
padding-top:90px;

}

/*============= Main =============*/

.main{

padding:20px 0 40px;

}

.page-title{

font-size:38px;
font-weight:700;
color:#222;

}

.page-title span{

color:#0d6efd;

}

.employee-card,
.table-card{

background:#fff;
padding:30px;
border-radius:18px;
border:none;
box-shadow:0 8px 30px rgba(0,0,0,.06);

}

.form-label{

font-weight:600;
margin-bottom:8px;

}

.form-control{

height:48px;
border-radius:10px;
border:1px solid #dce3ec;

}

.form-control:focus{

box-shadow:none;
border-color:#0d6efd;

}

.btn-primary{

padding:10px 24px;
border-radius:10px;
font-weight:600;

}

.btn-success{

padding:10px 18px;
border-radius:10px;
font-weight:600;

}

.table-scroll{

max-height:340px;
overflow-y:auto;

}

.table-scroll::-webkit-scrollbar{

width:8px;

}

.table-scroll::-webkit-scrollbar-thumb{

background:#cfd8dc;
border-radius:10px;

}

.table thead th{

position:sticky;
top:0;
background:white;
z-index:100;
font-weight:700;

}

.table tbody tr{

transition:.3s;

}

.table tbody tr:hover{

background:#f7fbff;

}



</style>

</head>

<body>

<%
request.setAttribute("activePage", "Employee");%>
<%@ include file="NavFoot/Navbar.jsp" %>

<!--========== MAIN START ==========-->

<div class="container main">


<!--================ ADD EMPLOYEE CARD ================-->

<div class="employee-card mt-4">

<div class="d-flex justify-content-between align-items-center mb-4">

<div>

<h4 class="fw-bold mb-1">
<i class="bi bi-person-plus-fill text-primary"></i>
Add New Employee
</h4>

<p class="text-muted mb-0">
Fill employee information below
</p>

</div>



</div>


<form action="employee" method="post">

<div class="row g-4">

<div class="col-lg-6">

<label class="form-label fw-semibold">

Employee Name

</label>

<input
type="text"
name="name"
class="form-control"
placeholder="Enter employee name"
required>

</div>


<div class="col-lg-6">

<label class="form-label fw-semibold">

Work Email

</label>

<input
type="email"
name="email"
class="form-control"
placeholder="Enter work email"
required>

</div>


<div class="col-lg-6">

<label class="form-label fw-semibold">

Department

</label>

<input
type="text"
name="department"
class="form-control"
placeholder="Department"
required>

</div>


<div class="col-lg-6">

<label class="form-label fw-semibold">

Salary

</label>

<input
type="number"
name="salary"
class="form-control"
placeholder="Enter Salary"
min="0"
step="0.01"
required>

</div>

</div>


<div class="mt-4">

<button
type="submit"
class="btn btn-primary px-4">

<i class="bi bi-plus-circle"></i>

Add Employee

</button>

<button
type="reset"
class="btn btn-outline-secondary ms-2">

<i class="bi bi-arrow-clockwise"></i>

Reset

</button>

</div>

</form>

</div>



<!--================ EMPLOYEE TABLE ================-->

<div class="table-card mt-4">

<div class="d-flex justify-content-between align-items-center mb-3">

<div>

<h4 class="fw-bold mb-1">

<i class="bi bi-people-fill text-primary"></i>

Employee List

</h4>

<p class="text-muted mb-0">

Registered Employees

</p>

</div>

<span class="badge bg-primary fs-6">

<%= employees != null ? employees.size() : 0 %>

Employees

</span>

</div>


<div class="table-scroll">

<table class="table table-hover align-middle">

<thead>

<tr>

<th>Employee ID</th>

<th>Name</th>

<th>Email</th>

<th>Department</th>

<th>Salary</th>

<th>Role</th>

</tr>

</thead>

<tbody>


<%
if (employees != null) {
    for (EmployeeClass emp : employees) {
      if(emp.getRole().toString().equals("EMPLOYEE")){

%>

<tr>

    <td>
        <span class="fw-semibold">
            <%= emp.getEmpid() %>
        </span>
    </td>

    <td>
        <%= emp.getName() %>
    </td>

    <td>
        <%= emp.getEmail() %>
    </td>

    <td>

        <span class="badge bg-info text-dark px-3 py-2">

            <%= emp.getDepartment() %>

        </span>

    </td>

    <td>

        ₹ <%= String.format("%,.2f", emp.getSalary()) %>

    </td>

    <td>



<span class="badge bg-danger">

<%= emp.getRole() %>

</span>

<%
}else{
%>

<span class="badge bg-success">

<%= emp.getRole() %>

</span>

<%
}
%>

    </td>

</tr>

<%
    }
}else{
%>

<tr>

<td colspan="6" class="text-center py-5">

<i class="bi bi-people display-5 text-secondary"></i>

<h5 class="mt-3 text-secondary">

No Employee Found

</h5>

<p class="text-muted">

Add your first employee.

</p>

</td>

</tr>

<%
}
%>

</tbody>

</table>

</div>


</div>


</div>

</div>




<%@ include file="NavFoot/Footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>

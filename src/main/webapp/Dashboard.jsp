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
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>HRMS Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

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

/* ================= MAIN ================= */

.main{

padding:25px 0 40px;

}

/* ================= WELCOME ================= */

.welcome{

margin-bottom:35px;

}

.welcome h2{

font-size:38px;
font-weight:700;
color:#1e293b;

}

.welcome p{

font-size:17px;
color:#6c757d;

}

/* ================= CARDS ================= */

.feature-card{

background:#fff;
border-radius:15px;
padding:28px;
border:1px solid #e8edf5;
min-height:165px;
transition:.3s;

}

.feature-card:hover{

transform:translateY(-4px);
box-shadow:0 10px 25px rgba(0,0,0,.08);

}

.feature-card h4{

font-weight:600;
font-size:22px;
margin-bottom:12px;

}

.feature-card p{

color:#6b7280;
font-size:15px;

}

/* ================= TABLE ================= */

.table-card{

background:#fff;
margin-top:35px;
padding:28px;
border-radius:15px;
border:1px solid #e8edf5;
box-shadow:0 5px 15px rgba(0,0,0,.05);

}

.table th{

font-weight:600;

}

.table td{

vertical-align:middle;

}

.badge{

font-size:12px;
padding:7px 14px;

}

/* ================= MOBILE ================= */

@media(max-width:991px){

.welcome h2{

font-size:30px;

}

.feature-card{

margin-bottom:20px;

}

}

</style>

</head>

<body>
<%
request.setAttribute("activePage", "Dashboard");%>
<%@ include file="NavFoot/Navbar.jsp" %>

<!-- Main -->

<div class="container main">

<div class="welcome">

<h2>

Welcome,
<%= ss.getName() %>

</h2>

<p>

People Operations · ADMIN

</p>

</div>

<div class="row g-4">

<!-- ================= LEAVE CARD ================= -->

<div class="col-lg-4 col-md-6">

    <div class="feature-card">

        <div class="d-flex align-items-center">

            <div class="bg-primary bg-opacity-10 rounded-circle p-3 me-3">

                <i class="bi bi-calendar-check text-primary fs-3"></i>

            </div>

            <h4 class="mb-0">Leave</h4>

        </div>

        <p class="mt-4">

            Submit leave requests and track approvals.

        </p>

    </div>

</div>

<!-- ================= DOCUMENT CARD ================= -->

<div class="col-lg-4 col-md-6">

    <div class="feature-card">

        <div class="d-flex align-items-center">

            <div class="bg-success bg-opacity-10 rounded-circle p-3 me-3">

                <i class="bi bi-folder2-open text-success fs-3"></i>

            </div>

            <h4 class="mb-0">Documents</h4>

        </div>

        <p class="mt-4">

            Upload secure personal files.

        </p>

    </div>

</div>

<!-- ================= EMPLOYEE CARD ================= -->

<div class="col-lg-4 col-md-6">

    <div class="feature-card">

        <div class="d-flex align-items-center">

            <div class="bg-warning bg-opacity-10 rounded-circle p-3 me-3">

                <i class="bi bi-people text-warning fs-3"></i>

            </div>

            <h4 class="mb-0">Employees</h4>

        </div>

        <p class="mt-4">

            Manage employee accounts.

        </p>

    </div>

</div>

</div>

<!-- ================= TABLE ================= -->

<div class="table-card">

<h2 class="fw-bold mb-4">

Recent Leave Requests

</h2>

<div class="table-responsive">

<table class="table align-middle table-hover">

<thead class="table-light">

<tr>

<th>Employee</th>

<th>Leave Type</th>

<th>Dates</th>

<th>Status</th>

</tr>

</thead>

<tbody>

<tr>

<td><%= ss.getName() %></td>

<td>Annual Leave</td>

<td>13 Aug 2026 - 14 Aug 2026</td>

<td>

<span class="badge rounded-pill bg-success">

APPROVED

</span>

</td>

</tr>

<tr>

<td><%= ss.getName() %></td>

<td>Sick Leave</td>

<td>07 Aug 2026 - 09 Aug 2026</td>

<td>

<span class="badge rounded-pill bg-success">

APPROVED

</span>

</td>

</tr>

<tr>

<td><%= ss.getName() %></td>

<td>Casual Leave</td>

<td>31 Jul 2026</td>

<td>

<span class="badge rounded-pill bg-danger">

REJECTED

</span>

</td>

</tr>

<tr>

<td><%= ss.getName() %></td>

<td>Sick Leave</td>

<td>29 Jul 2026 - 31 Jul 2026</td>

<td>

<span class="badge rounded-pill bg-success">

APPROVED
</span>
</td>
</tr>

</tbody>

</table>

</div>

</div>

</div>

<%@ include file="NavFoot/Footer.jsp" %>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>
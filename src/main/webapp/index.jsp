<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>HRMS</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

<style>

body{
    background:#eef4ff;
}

.hero{
    min-height:90vh;
}

.feature-card{
    transition:.3s;
    border:none;
    border-radius:15px;
}

.feature-card:hover{
    transform:translateY(-6px);
}

.icon{
    width:65px;
    height:65px;
    border-radius:50%;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:28px;
    background:#e7f1ff;
    color:#0d6efd;
}

</style>

</head>
<body>

<nav class="navbar navbar-expand-lg bg-white shadow-sm fixed-top">
<div class="container">

<a class="navbar-brand fw-bold fs-3 text-primary" href="#">
HRMS
</a>

<div>

<a href="login.jsp" class="btn btn-primary">
    <i class="bi bi-box-arrow-in-right me-1"></i>
    Login
</a>

</div>

</div>
</nav>

<section class="hero d-flex align-items-center">

<div class="container">

<div class="text-center mb-5">

<h1 class="display-4 fw-bold">
Human Resource Management System
</h1>

<p class="text-secondary fs-5 mt-3">
A smarter way to manage Employees, Attendance, Payroll and Leave.
</p>

<a href="login.jsp" class="btn btn-primary btn-lg px-5 mt-3">
    <i class="bi bi-box-arrow-in-right me-2"></i>
    Login
</a>

</div>

<div class="row g-4">

<div class="col-md-4">

<div class="card feature-card shadow-sm p-4 text-center">

<div class="icon mx-auto mb-3">
<i class="bi bi-people-fill"></i>
</div>

<h5>Employee Management</h5>

<p class="text-muted">
Manage employee records with ease.
</p>

</div>

</div>

<div class="col-md-4">

<div class="card feature-card shadow-sm p-4 text-center">

<div class="icon mx-auto mb-3">
<i class="bi bi-calendar-check"></i>
</div>

<h5>Documentation</h5>

<p class="text-muted">
Upload, organize and access employee documents.
</p>

</div>

</div>

<div class="col-md-4">

<div class="card feature-card shadow-sm p-4 text-center">

<div class="icon mx-auto mb-3">
<i class="bi bi-cash-stack"></i>
</div>

<h5>Leave Management</h5>

<p class="text-muted">
Apply, approve and track employee leave requests.</p>

</div>

</div>

</div>

</div>

</section>

<%@ include file="NavFoot/Footer.jsp" %>


</body>
</html>

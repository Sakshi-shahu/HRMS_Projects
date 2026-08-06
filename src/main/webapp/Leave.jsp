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

<meta name="viewport"
content="width=device-width, initial-scale=1">

<title>Leave Requests</title>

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

/* ================= MAIN ================= */


.main{

padding:25px 0 40px;

}


.page-title{

font-size:38px;
font-weight:700;
color:#222;
margin-bottom:30px;

}


/* ================= FORM ================= */


.form-card{

background:#fff;
padding:30px;
border-radius:15px;
border:1px solid #e6edf5;
box-shadow:0 6px 18px rgba(0,0,0,.05);

}


.form-card h4{

font-weight:600;
margin-bottom:20px;

}


.form-label{

font-weight:600;

}


.form-control,
.form-select{

height:46px;

}


textarea.form-control{

height:110px;
resize:none;

}


/* ================= TABLE ================= */


.table-card{

background:#fff;
margin-top:35px;
padding:28px;
border-radius:15px;
border:1px solid #e6edf5;
box-shadow:0 6px 18px rgba(0,0,0,.05);

}


.table th{

font-weight:600;

}


.badge{

padding:7px 14px;
font-size:12px;

}


.btn-success,
.btn-danger{

border-radius:20px;

}


</style>

</head>


<body>



<%
request.setAttribute("activePage", "Leave");%>
<%@ include file="NavFoot/Navbar.jsp" %>
<!-- ================= MAIN ================= -->

<div class="container main">


<div class="mb-4">


<h2 class="page-title">

Leave Requests

</h2>


<p class="text-muted">

Submit a new leave request and manage previous requests.

</p>


</div>



<!-- ================= NEW REQUEST ================= -->


<div class="form-card">


<h4 class="mb-4">

New Request

</h4>



<form action="LeaveServlet" method="post">


<div class="row">



<div class="col-md-4 mb-3">


<label class="form-label">

Type

</label>



<select class="form-select" name="type" required>
<option value="">Select Type</option>
<option value="Annual">Annual</option>
<option value="Sick">Sick</option>
<option value="Casual">Casual</option>
<option value="Unpaid">Unpaid</option>
</select>


</div>





<div class="col-md-4 mb-3">


<label class="form-label">

Start Date

</label>



<input

type="date"

class="form-control"

name="startDate"

required>


</div>





<div class="col-md-4 mb-3">


<label class="form-label">

End Date

</label>



<input

type="date"

class="form-control"

name="endDate"

required>


</div>



</div>





<div class="mb-4">


<label class="form-label">

Reason

</label>



<textarea

class="form-control"

name="reason"

placeholder="Enter leave reason..."

required></textarea>


</div>





<div class="text-end">


<button

type="submit"

class="btn btn-primary px-4">


<i class="bi bi-send-fill"></i>


Submit Request


</button>


</div>



</form>



</div>





<!-- ================= RECENT REQUESTS ================= -->



<div class="table-card">



<div class="d-flex justify-content-between align-items-center mb-4">


<h4 class="fw-bold mb-0">

Recent Leave Requests

</h4>


</div>




<div class="table-responsive">



<table class="table table-hover align-middle">



<thead class="table-light">


<tr>


<th>

Employee

</th>


<th>

Type

</th>


<th>

Dates

</th>


<th>

Reason

</th>


<th>

Status

</th>


<th>

Action

</th>


</tr>


</thead>




<tbody>


<!-- Rows Part 3 me aayengi -->

<!-- ================= LEAVE ROWS ================= -->


<tr>


<td>

<%= ss.getName() %>

</td>


<td>

Annual

</td>


<td>

13 Aug 2026 - 14 Aug 2026

</td>


<td>

Family Function

</td>


<td>


<span class="badge bg-warning text-dark">

Pending

</span>


</td>


<td>


<a href="ApproveLeave?id=1"

class="btn btn-success btn-sm me-2">


<i class="bi bi-check-circle"></i>

Approve


</a>



<a href="RejectLeave?id=1"

class="btn btn-danger btn-sm">


<i class="bi bi-x-circle"></i>

Reject


</a>



</td>


</tr>






<tr>


<td>

<%= ss.getName() %>

</td>


<td>

Sick

</td>


<td>

07 Aug 2026 - 09 Aug 2026

</td>


<td>

High Fever

</td>


<td>


<span class="badge bg-success">

Approved

</span>


</td>



<td>

<!-- Approved hai isliye koi action nahi -->

</td>


</tr>







<tr>


<td>

<%= ss.getName() %>

</td>


<td>

Casual

</td>


<td>

31 Jul 2026

</td>


<td>

Personal Work

</td>


<td>


<span class="badge bg-danger">

Rejected

</span>


</td>



<td>

<!-- Rejected hai isliye koi action nahi -->

</td>


</tr>







<tr>


<td>

<%= ss.getName() %>

</td>


<td>

Unpaid

</td>


<td>

20 Jul 2026 - 22 Jul 2026

</td>


<td>

Emergency

</td>


<td>


<span class="badge bg-warning text-dark">

Pending

</span>


</td>



<td>



<a href="ApproveLeave?id=4"

class="btn btn-success btn-sm me-2">


<i class="bi bi-check-circle"></i>

Approve


</a>




<a href="RejectLeave?id=4"

class="btn btn-danger btn-sm">


<i class="bi bi-x-circle"></i>

Reject


</a>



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
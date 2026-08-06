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


<title>Documents</title>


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





/* ================= DOCUMENT CARD ================= */


.document-card{

background:#fff;
padding:30px;
border-radius:15px;
border:1px solid #e6edf5;
box-shadow:0 6px 18px rgba(0,0,0,.05);

}



.document-card h5{

font-weight:600;

}



.form-control{

height:46px;

}



.btn-upload{

background:#0d6efd;
color:white;
border-radius:20px;
padding:8px 25px;

}



.btn-upload:hover{

background:#084298;
color:white;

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



.download{

color:#0d6efd;
text-decoration:none;

}



.download:hover{

text-decoration:underline;

}


</style>


</head>



<body>


<%
request.setAttribute("activePage", "Document");%>
<%@ include file="NavFoot/Navbar.jsp" %>

<!-- ================= MAIN ================= -->


<div class="container main">

<div class="mb-4">
<h2 class="page-title">My Documents</h2>


<p class="text-muted"
Upload and manage your important documents.
</p>
</div>





<!-- ================= UPLOAD CARD ================= -->


<div class="document-card">



<h5>Upload Document</h5><hr>




<form action="DocumentUploadServlet"
method="post"
enctype="multipart/form-data">
<div class="mb-3">
<label class="form-label">
Select Document
</label>
<input type="file" class="form-control" name="document"

accept=".pdf,.jpg,.jpeg,.png"

required>



</div>





<button type="submit"

class="btn btn-upload">


<i class="bi bi-cloud-upload"></i>

Upload


</button>




</form>



<p class="text-muted mt-3 mb-0">

PDF, JPG, or PNG. Maximum size 5 MB

</p>



</div>







<!-- ================= DOCUMENT TABLE ================= -->



<div class="table-card">



<h5 class="mb-4 fw-bold">

Uploaded Documents

</h5>





<div class="table-responsive">





<table class="table table-hover align-middle">





<thead class="table-light">


<tr>


<th>

File

</th>



<th>

Type

</th>



<th>

Size

</th>







<th>Action</th></tr>


</thead>
<tbody>




<!-- Database se documents yaha load honge -->



<tr>



<td>

Servlet+JSP+JDBC Interview Questions.pdf

</td>




<td>

application/pdf

</td>




<td>

702670 bytes

</td>





<td><a href="DownloadDocument?id=1"class="download"><i class="bi bi-download"></i>Download</a></td></tr><tr><td>Resume.pdf</td><td>

application/pdf</td>

<td>500 KB</td>
<td><a href="DownloadDocument?id=2"class="download"><i class="bi bi-download"></i>Download</a></td>
</tr></tbody>





</table>





</div>





</div>

</div>
<!-- ================= MAIN CONTAINER CLOSE ================= -->





<!-- ================= FOOTER ================= -->


<%@ include file="NavFoot/Footer.jsp" %>





<!-- Bootstrap JS -->


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">

</script>





</body>

</html>
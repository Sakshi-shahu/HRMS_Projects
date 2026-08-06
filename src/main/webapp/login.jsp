<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>HRMS - Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">


<style>

body{

    background:#eef4ff;
    font-family:Segoe UI,sans-serif;

}


.login-section{

    min-height:100vh;

}


.card{

    border:none;
    border-radius:18px;

}


.form-control{

    height:48px;

}


.form-control:focus{

    box-shadow:none;
    border-color:#0d6efd;

}


.input-group-text{

    background:white;

}


.btn{

    height:48px;

}

</style>


</head>


<body>


<div class="container login-section d-flex justify-content-center align-items-center">


<div class="col-md-5">


<div class="card shadow-lg">


<div class="card-body p-5">


<h3 class="text-center fw-bold mb-2">

Login

</h3>


<p class="text-center text-muted mb-4">

Enter your credentials

</p>



<form action="logins" method="post">



<div class="mb-3">


<label class="form-label">

Email

</label>


<div class="input-group">


<span class="input-group-text">

<i class="bi bi-envelope"></i>

</span>


<input
type="email"
class="form-control"
name="email"
placeholder="Enter your email"
required>


</div>


</div>




<div class="mb-4">


<label class="form-label">

Password

</label>


<div class="input-group">


<span class="input-group-text">

<i class="bi bi-lock"></i>

</span>


<input
type="password"
class="form-control"
name="pass"
placeholder="Enter your password"
required>


</div>


</div>




<div class="d-grid">


<button class="btn btn-primary">


<i class="bi bi-box-arrow-in-right me-2"></i>

Login


</button>


</div>



</form>




<div class="text-center mt-4">


<a href="index.jsp" class="text-decoration-none">


<i class="bi bi-arrow-left"></i>

Back to Home


</a>


</div>



</div>


</div>


</div>


</div>



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>


</body>

</html>
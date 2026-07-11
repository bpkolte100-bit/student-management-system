<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Add Student</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{
    background:#f4f7fc;
    font-family:Arial, Helvetica, sans-serif;
}

.navbar{
    box-shadow:0px 2px 10px rgba(0,0,0,0.2);
}

.card{
    border:none;
    border-radius:18px;
    box-shadow:0px 8px 25px rgba(0,0,0,.12);
}

.card-header{
    background:linear-gradient(135deg,#0d6efd,#4f9dff);
    color:white;
    font-size:26px;
    font-weight:bold;
    text-align:center;
    padding:18px;
}

.form-label{
    font-weight:600;
}

.form-control,
.form-select{
    border-radius:10px;
}

.btn{
    border-radius:10px;
}

footer{
    margin-top:50px;
    background:#212529;
    color:white;
    padding:20px;
    text-align:center;
}

</style>

</head>

<body>

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">

<div class="container">

<a class="navbar-brand fw-bold" href="index.jsp">

<i class="bi bi-mortarboard-fill"></i>

Student Management System

</a>

<div>

<a href="index.jsp" class="btn btn-outline-light me-2">
<i class="bi bi-house-fill"></i>
Home
</a>

<a href="allStudents" class="btn btn-warning">
<i class="bi bi-people-fill"></i>
View Students
</a>

</div>

</div>

</nav>

<div class="container mt-5">

<div class="row justify-content-center">

<div class="col-lg-10">

<div class="card">

<div class="card-header">

<i class="bi bi-person-plus-fill"></i>

Add New Student

</div>

<div class="card-body p-4">

<form action="addStudent" method="post">

<div class="row">
    <!-- First Name -->
<div class="col-md-6 mb-3">
    <label class="form-label">First Name</label>
    <input type="text" class="form-control" name="firstName" required>
</div>

<!-- Last Name -->
<div class="col-md-6 mb-3">
    <label class="form-label">Last Name</label>
    <input type="text" class="form-control" name="lastName" required>
</div>

<!-- Gender -->
<div class="col-md-6 mb-3">
    <label class="form-label">Gender</label>
    <select class="form-select" name="gender">
        <option>Male</option>
        <option>Female</option>
        <option>Other</option>
    </select>
</div>

<!-- Date of Birth -->
<div class="col-md-6 mb-3">
    <label class="form-label">Date of Birth</label>
    <input type="date" class="form-control" name="dob">
</div>

<!-- Email -->
<div class="col-md-6 mb-3">
    <label class="form-label">Email</label>
    <input type="email" class="form-control" name="email" required>
</div>

<!-- Phone -->
<div class="col-md-6 mb-3">
    <label class="form-label">Phone</label>
    <input type="text" class="form-control" name="phone">
</div>

<!-- Address -->
<div class="col-12 mb-3">
    <label class="form-label">Address</label>
    <textarea class="form-control" rows="3" name="address"></textarea>
</div>

<!-- Course -->
<div class="col-md-6 mb-3">
    <label class="form-label">Course</label>
    <input type="text" class="form-control" name="course">
</div>

<!-- Year -->
<div class="col-md-6 mb-3">
    <label class="form-label">Year</label>
    <input type="number" class="form-control" name="year">
</div>

<!-- Department -->
<div class="col-md-6 mb-3">
    <label class="form-label">Department</label>
    <input type="text" class="form-control" name="department">
</div>

<!-- Admission Date -->
<div class="col-md-6 mb-4">
    <label class="form-label">Admission Date</label>
    <input type="date" class="form-control" name="admissionDate">
</div>
<div class="col-12 text-center mt-3">

    <button type="submit" class="btn btn-success btn-lg px-5 me-3">
        <i class="bi bi-person-plus-fill"></i>
        Add Student
    </button>

    <a href="allStudents" class="btn btn-primary btn-lg px-5 me-3">
        <i class="bi bi-people-fill"></i>
        View Students
    </a>

    <a href="index.jsp" class="btn btn-secondary btn-lg px-5">
        <i class="bi bi-house-fill"></i>
        Home
    </a>

</div>

</div>

</form>

</div>

</div>

</div>

</div>

</div>

<footer>

    <p class="mb-0">
        Student Management System © 2026 | Developed by <strong>Bhagyashree Kolte</strong>
    </p>

</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>

</html>
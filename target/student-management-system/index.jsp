<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Student Management System</title>

<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

<style>

body{
    background:#f4f7fc;
    font-family:Arial, Helvetica, sans-serif;
}

/* Navbar */

.navbar{
    box-shadow:0px 2px 10px rgba(0,0,0,0.2);
}

/* Hero */

.hero{
    background:linear-gradient(135deg,#0d6efd,#4f9dff);
    color:white;
    padding:70px 20px;
    border-radius:20px;
    margin-top:30px;
    text-align:center;
}

.hero h1{
    font-weight:bold;
    font-size:42px;
}

.hero p{
    font-size:18px;
}

/* Cards */

.card{
    border:none;
    border-radius:15px;
    transition:0.3s;
    box-shadow:0 5px 15px rgba(0,0,0,.1);
}

.card:hover{
    transform:translateY(-8px);
}

.icon{
    font-size:55px;
    color:#0d6efd;
}

/* Footer */

footer{
    margin-top:60px;
    padding:20px;
    background:#212529;
    color:white;
    text-align:center;
}

</style>

</head>

<body>

<!-- Navbar -->

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">

<div class="container">

<a class="navbar-brand fw-bold" href="index.jsp">
<i class="bi bi-mortarboard-fill"></i>
Student Management System
</a>

</div>

</nav>

<div class="container">

<!-- Hero -->

<div class="hero">

<h1>Welcome 👋</h1>

<p class="mt-3">
Manage student records quickly and efficiently using the Student Management System.
</p>

<div class="mt-4">

<a href="add-student.jsp" class="btn btn-light btn-lg me-3">
<i class="bi bi-person-plus-fill"></i>
Add Student
</a>

<a href="allStudents" class="btn btn-warning btn-lg">
<i class="bi bi-people-fill"></i>
View Students
</a>

</div>

</div>

<!-- Cards -->

<div class="row mt-5">

<div class="col-md-4 mb-4">

<div class="card p-4 text-center">

<div class="icon">
<i class="bi bi-person-plus-fill"></i>
</div>

<h4 class="mt-3">Add Student</h4>

<p>
Register new students into the database.
</p>

<a href="add-student.jsp"
class="btn btn-success">
Go
</a>

</div>

</div>

<div class="col-md-4 mb-4">

<div class="card p-4 text-center">

<div class="icon">
<i class="bi bi-people-fill"></i>
</div>

<h4 class="mt-3">View Students</h4>

<p>
View, edit and delete student records.
</p>

<a href="allStudents"
class="btn btn-primary">
Go
</a>

</div>

</div>

<div class="col-md-4 mb-4">

<div class="card p-4 text-center">

<div class="icon">
<i class="bi bi-database-fill"></i>
</div>

<h4 class="mt-3">Database</h4>

<p>
All student records are securely stored in MySQL.
</p>

<button class="btn btn-secondary" disabled>
Connected
</button>

</div>

</div>

</div>

</div>

<footer>

Student Management System © 2026

<br>

Developed by <b>Bhagyashree Kolte</b>

</footer>

</body>

</html>
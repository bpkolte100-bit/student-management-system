<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.student.model.Student" %>

<%
Student student = (Student) request.getAttribute("student");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>Edit Student</title>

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

<i class="bi bi-pencil-square"></i>

Edit Student

</div>

<div class="card-body p-4">

<form action="updateStudent" method="post">

<input
type="hidden"
name="studentId"
value="<%= student.getStudentId() %>">

<div class="row">
    <div class="col-md-6 mb-3">

    <label class="form-label">First Name</label>

    <input
        type="text"
        class="form-control"
        name="firstName"
        value="<%= student.getFirstName() %>"
        required>

</div>

<div class="col-md-6 mb-3">

    <label class="form-label">Last Name</label>

    <input
        type="text"
        class="form-control"
        name="lastName"
        value="<%= student.getLastName() %>"
        required>

</div>

<div class="col-md-6 mb-3">

    <label class="form-label">Email</label>

    <input
        type="email"
        class="form-control"
        name="email"
        value="<%= student.getEmail() %>"
        required>

</div>

<div class="col-md-6 mb-3">

    <label class="form-label">Course</label>

    <input
        type="text"
        class="form-control"
        name="course"
        value="<%= student.getCourse() %>"
        required>

</div>

<div class="col-md-6 mb-3">

    <label class="form-label">Department</label>

    <input
        type="text"
        class="form-control"
        name="department"
        value="<%= student.getDepartment() %>">

</div>
<div class="col-12 text-center mt-4">

    <button type="submit" class="btn btn-success btn-lg px-5 me-3">
        <i class="bi bi-floppy-fill"></i>
        Update Student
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

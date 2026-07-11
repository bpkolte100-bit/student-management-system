<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.student.model.Student" %>

<%
List<Student> students = (List<Student>) request.getAttribute("students");
String success = request.getParameter("success");
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1">

<title>View Students</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">


<style>

body{
    background:#f4f7fc;
    font-family:Arial,Helvetica,sans-serif;
}

.navbar{
    box-shadow:0 2px 12px rgba(0,0,0,.2);
}

.card{
    border:none;
    border-radius:18px;
    box-shadow:0 8px 20px rgba(0,0,0,.1);
    padding:20px;
}

.table th{
    background:#0d6efd;
    color:white;
}

.table tbody tr:hover{
    background:#eef5ff;
    transform:scale(1.01);
    transition:.3s;
}

.badge{
    font-size:14px;
}

.btn{
    border-radius:8px;
}

footer{
    margin-top:50px;
    background:#212529;
    color:white;
    text-align:center;
    padding:18px;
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


<a href="add-student.jsp" class="btn btn-success">

<i class="bi bi-person-plus-fill"></i>

Add Student

</a>


</div>


</div>

</nav>
<div class="container mt-5">


<%
if(success != null){
%>


<% if(success.equals("added")){ %>

<div class="alert alert-success alert-dismissible fade show" role="alert">

<i class="bi bi-check-circle-fill"></i>

<b> Student added successfully!</b>

<button type="button" class="btn-close" data-bs-dismiss="alert"></button>

</div>


<% } else if(success.equals("updated")){ %>

<div class="alert alert-primary alert-dismissible fade show" role="alert">

<i class="bi bi-pencil-square"></i>

<b> Student updated successfully!</b>

<button type="button" class="btn-close" data-bs-dismiss="alert"></button>

</div>


<% } else if(success.equals("deleted")){ %>

<div class="alert alert-danger alert-dismissible fade show" role="alert">

<i class="bi bi-trash-fill"></i>

<b> Student deleted successfully!</b>

<button type="button" class="btn-close" data-bs-dismiss="alert"></button>

</div>


<% } %>


<%
}
%>



<div class="card">


<h2 class="text-center text-primary mb-4">

<i class="bi bi-people-fill"></i>

Student Records

</h2>



<div class="text-end mb-3">

<h5>

Total Students :

<span class="badge bg-primary">

<%= students != null ? students.size() : 0 %>

</span>

</h5>

</div>



<div class="row mb-4">

<div class="col-md-6">

<input
type="text"
id="searchInput"
class="form-control"
placeholder="🔍 Search by Name, Email, Course, Department">

</div>

</div>



<div class="table-responsive">


<table class="table table-bordered table-hover align-middle text-center">


<thead>

<tr>

<th>ID</th>

<th>First Name</th>

<th>Last Name</th>

<th>Email</th>

<th>Course</th>

<th>Department</th>

<th>Actions</th>

</tr>

</thead>


<tbody>
    <%

if(students != null){

    for(Student s : students){

%>


<tr>


<td>

<span class="badge bg-dark">

#<%= s.getStudentId() %>

</span>

</td>



<td>

<%= s.getFirstName() %>

</td>



<td>

<%= s.getLastName() %>

</td>



<td>

<%= s.getEmail() %>

</td>



<td>

<%= s.getCourse() %>

</td>



<td>

<span class="badge bg-success">

<%= s.getDepartment() %>

</span>

</td>




<td>


<a href="editStudent?id=<%= s.getStudentId() %>"
class="btn btn-warning btn-sm">

<i class="bi bi-pencil-square"></i>

Edit

</a>



<a href="deleteStudent?id=<%= s.getStudentId() %>"
class="btn btn-danger btn-sm"

onclick="return confirm('Are you sure you want to delete this student?');">


<i class="bi bi-trash-fill"></i>

Delete


</a>


</td>


</tr>



<%

    }

}

%>


</tbody>


</table>


</div>


</div>


</div>
<footer>

<div class="container">

<p class="mb-1">

<b>Student Management System</b>

</p>


<p class="mb-0">

Developed by <b>Bhagyashree Kolte</b> 

</p>


</div>

</footer>



<script>


const searchInput = document.getElementById("searchInput");


searchInput.addEventListener("keyup", function(){


let filter = this.value.toLowerCase();


let rows = document.querySelectorAll("tbody tr");



rows.forEach(function(row){


let firstName = row.cells[1].innerText.toLowerCase();

let lastName = row.cells[2].innerText.toLowerCase();

let email = row.cells[3].innerText.toLowerCase();

let course = row.cells[4].innerText.toLowerCase();

let department = row.cells[5].innerText.toLowerCase();



if(

firstName.includes(filter) ||

lastName.includes(filter) ||

email.includes(filter) ||

course.includes(filter) ||

department.includes(filter)

){


row.style.display = "";


}

else{


row.style.display = "none";


}


});


});






setTimeout(function(){


let alert = document.querySelector(".alert");


if(alert){


let bsAlert = bootstrap.Alert.getOrCreateInstance(alert);

bsAlert.close();


}


},3000);


</script>



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>



</body>

</html>
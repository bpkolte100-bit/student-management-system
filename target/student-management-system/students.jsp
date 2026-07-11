<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.student.model.Student" %>

<%
    List<Student> students = (List<Student>) request.getAttribute("students");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Students</title>

<style>

body{
    font-family:Arial;
    margin:30px;
    background:#f5f5f5;
}

h2{
    text-align:center;
}

table{
    width:100%;
    border-collapse:collapse;
    background:white;
}

th{
    background:#4CAF50;
    color:white;
    padding:12px;
}

td{
    padding:10px;
    border:1px solid #ddd;
}

tr:nth-child(even){
    background:#f2f2f2;
}

.editBtn{
    background:#2196F3;
    color:white;
    padding:6px 12px;
    text-decoration:none;
    border-radius:4px;
}

.editBtn:hover{
    background:#0b7dda;
}

.backBtn{
    display:inline-block;
    margin-top:20px;
    padding:10px 20px;
    background:#4CAF50;
    color:white;
    text-decoration:none;
    border-radius:4px;
}
.delete-btn{
    background:#f44336;
    color:white;
    padding:6px 12px;
    text-decoration:none;
    border-radius:4px;
    margin-left:8px;
}

.delete-btn:hover{
    background:#d32f2f;
}

</style>

</head>

<body>
    <h2 style="color:red;">Student List</h2>

<table>

<tr>
    <th>ID</th>
    <th>First Name</th>
    <th>Last Name</th>
    <th>Email</th>
    <th>Course</th>
    <th>Department</th>
    <th>Actions</th>
</tr>

<%
if(students!=null){

    for(Student s:students){
%>

<tr>

<td><%=s.getStudentId()%></td>

<td><%=s.getFirstName()%></td>

<td><%=s.getLastName()%></td>

<td><%=s.getEmail()%></td>

<td><%=s.getCourse()%></td>

<td><%=s.getDepartment()%></td>

<td>
    <a class="edit-btn" href="editStudent?id=<%= s.getStudentId() %>">Edit</a>

    <a class="delete-btn"
       href="deleteStudent?id=<%= s.getStudentId() %>"
       onclick="return confirm('Are you sure you want to delete this student?');">
       Delete
    </a>
</td>
</tr>

<%
    }
}
%>

</table>

<br>

<a class="backBtn" href="index.jsp">Back To Home</a>

</body>
</html>
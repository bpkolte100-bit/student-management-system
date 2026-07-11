package com.student.controller;

import java.io.IOException;

import com.student.dao.StudentDAO;
import com.student.model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/addStudent")
public class AddStudentServlet extends HttpServlet {


    @Override
protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    Student student = new Student();

    student.setFirstName(request.getParameter("firstName"));
    student.setLastName(request.getParameter("lastName"));
    student.setGender(request.getParameter("gender"));
    student.setDob(request.getParameter("dob"));
    student.setEmail(request.getParameter("email"));
    student.setPhone(request.getParameter("phone"));
    student.setAddress(request.getParameter("address"));
    student.setCourse(request.getParameter("course"));
    student.setYear(Integer.parseInt(request.getParameter("year")));
    student.setDepartment(request.getParameter("department"));
    student.setAdmissionDate(request.getParameter("admissionDate"));

    StudentDAO dao = new StudentDAO();

    dao.addStudent(student);

    response.sendRedirect("allStudents?success=added");
}
}
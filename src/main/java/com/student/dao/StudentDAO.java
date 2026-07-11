package com.student.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.student.model.Student;
import com.student.util.DBConnection;

public class StudentDAO {

    public boolean addStudent(Student student) {

    String sql = "INSERT INTO students (first_name, last_name, gender, dob, email, phone, address, course, year, department, admission_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

    try (
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql)
    ) {

        ps.setString(1, student.getFirstName());
        ps.setString(2, student.getLastName());
        ps.setString(3, student.getGender());
        ps.setString(4, student.getDob());
        ps.setString(5, student.getEmail());
        ps.setString(6, student.getPhone());
        ps.setString(7, student.getAddress());
        ps.setString(8, student.getCourse());
        ps.setInt(9, student.getYear());
        ps.setString(10, student.getDepartment());
        ps.setString(11, student.getAdmissionDate());

        return ps.executeUpdate() > 0;

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return false;
}

public List<Student> getAllStudents() {

    List<Student> students = new ArrayList<>();

    String sql = "SELECT * FROM students";

    try (
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery()
    ) {

        while (rs.next()) {

            Student student = new Student();

            student.setStudentId(rs.getInt("student_id"));
            student.setFirstName(rs.getString("first_name"));
            student.setLastName(rs.getString("last_name"));
            student.setGender(rs.getString("gender"));
            student.setDob(rs.getString("dob"));
            student.setEmail(rs.getString("email"));
            student.setPhone(rs.getString("phone"));
            student.setAddress(rs.getString("address"));
            student.setCourse(rs.getString("course"));
            student.setYear(rs.getInt("year"));
            student.setDepartment(rs.getString("department"));
            student.setAdmissionDate(rs.getString("admission_date"));

            students.add(student);
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return students;
}

public Student getStudentById(int studentId) {

    Student student = null;

    String sql = "SELECT * FROM students WHERE student_id = ?";

    try (
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql)
    ) {

        ps.setInt(1, studentId);

        ResultSet rs = ps.executeQuery();

        if (rs.next()) {

            student = new Student();

            student.setStudentId(rs.getInt("student_id"));
            student.setFirstName(rs.getString("first_name"));
            student.setLastName(rs.getString("last_name"));
            student.setGender(rs.getString("gender"));
            student.setDob(rs.getString("dob"));
            student.setEmail(rs.getString("email"));
            student.setPhone(rs.getString("phone"));
            student.setAddress(rs.getString("address"));
            student.setCourse(rs.getString("course"));
            student.setYear(rs.getInt("year"));
            student.setDepartment(rs.getString("department"));
            student.setAdmissionDate(rs.getString("admission_date"));
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return student;
}
public boolean updateStudent(Student student) {

    String sql = "UPDATE students SET first_name=?, last_name=?, email=?, course=?, department=? WHERE student_id=?";

    try (
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql)
    ) {

        ps.setString(1, student.getFirstName());
        ps.setString(2, student.getLastName());
        ps.setString(3, student.getEmail());
        ps.setString(4, student.getCourse());
        ps.setString(5, student.getDepartment());
        ps.setInt(6, student.getStudentId());

        return ps.executeUpdate() > 0;

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return false;
}
public boolean deleteStudent(int id) {

    String sql = "DELETE FROM students WHERE student_id = ?";

    try (
        Connection con = DBConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);
    ) {

        ps.setInt(1, id);

        return ps.executeUpdate() > 0;

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return false;
}

public List<Student> searchStudents(String keyword) {

    List<Student> students = new ArrayList<>();

    String sql = "SELECT * FROM students WHERE "
            + "first_name LIKE ? OR "
            + "last_name LIKE ? OR "
            + "email LIKE ? OR "
            + "course LIKE ? OR "
            + "department LIKE ?";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        String search = "%" + keyword + "%";

        ps.setString(1, search);
        ps.setString(2, search);
        ps.setString(3, search);
        ps.setString(4, search);
        ps.setString(5, search);

        ResultSet rs = ps.executeQuery();

        while (rs.next()) {

            Student student = new Student();

            student.setStudentId(rs.getInt("student_id"));
            student.setFirstName(rs.getString("first_name"));
            student.setLastName(rs.getString("last_name"));
            student.setEmail(rs.getString("email"));
            student.setCourse(rs.getString("course"));
            student.setYear(rs.getInt("year"));
            student.setDepartment(rs.getString("department"));

            students.add(student);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return students;
}

}
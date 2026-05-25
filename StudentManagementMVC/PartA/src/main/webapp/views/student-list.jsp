<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student List</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        table { border-collapse: collapse; width: 100%; margin-top: 15px; }
        th, td { border: 1px solid #ddd; padding: 10px; text-align: left; }
        th { background-color: #f4f4f4; }
        .btn { padding: 8px 12px; background-color: #007bff; color: white; text-decoration: none; border-radius: 4px; }
        .success { color: green; font-weight: bold; margin-bottom: 10px; }
    </style>
</head>
<body>
    <h1>📚 Student Management (MVC)</h1>
    
    <c:if test="${not empty param.message}">
        <div class="success">${param.message}</div>
    </c:if>
    
    <a href="${pageContext.request.contextPath}/student?action=new" class="btn">+ Add New Student</a>
    
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Code</th>
                <th>Name</th>
                <th>Email</th>
                <th>Major</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:if test="${empty students}">
                <tr>
                    <td colspan="6" style="text-align: center;">No students found</td>
                </tr>
            </c:if>
            
            <c:forEach var="student" items="${students}">
                <tr>
                    <td>${student.id}</td>
                    <td>${student.studentCode}</td>
                    <td>${student.fullName}</td>
                    <td>${student.email}</td>
                    <td>${student.major}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/student?action=edit&id=${student.id}">Edit</a> | 
                        <a href="${pageContext.request.contextPath}/student?action=delete&id=${student.id}" onclick="return confirm('Are you sure?')">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>
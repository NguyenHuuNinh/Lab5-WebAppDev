<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>
        <c:choose>
            <c:when test="${student != null}">Edit Student</c:when>
            <c:otherwise>Add New Student</c:otherwise>
        </c:choose>
    </title>
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .container { width: 50%; border: 1px solid #ccc; padding: 20px; border-radius: 5px; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; }
        .form-group input { width: 100%; padding: 8px; box-sizing: border-box; }
        button { padding: 10px 15px; background-color: #28a745; color: white; border: none; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <h2>
            <c:choose>
                <c:when test="${student != null}">Edit Student Form</c:when>
                <c:otherwise>Add New Student Form</c:otherwise>
            </c:choose>
        </h2>
        
        <form action="${pageContext.request.contextPath}/student" method="POST">
            <input type="hidden" name="action" value="${student != null ? 'update' : 'insert'}">
            
            <c:if test="${student != null}">
                <input type="hidden" name="id" value="${student.id}">
            </c:if>
            
            <div class="form-group">
                <label>Student Code:</label>
                <input type="text" name="studentCode" value="${student.studentCode}" 
                       ${student != null ? 'readonly style="background-color:#eee;"' : 'required'}>
            </div>
            
            <div class="form-group">
                <label>Full Name:</label>
                <input type="text" name="fullName" value="${student.fullName}" required>
            </div>
            
            <div class="form-group">
                <label>Email:</label>
                <input type="email" name="email" value="${student.email}" required>
            </div>
            
            <div class="form-group">
                <label>Major:</label>
                <input type="text" name="major" value="${student.major}" required>
            </div>
            
            <button type="submit">${student != null ? 'Update' : 'Save'}</button>
            <a href="${pageContext.request.contextPath}/student?action=list" style="margin-left: 10px;">Cancel</a>
        </form>
    </div>
</body>
</html>
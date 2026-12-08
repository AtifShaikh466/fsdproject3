<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employee Management</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 1000px; margin: 40px auto; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ccc; padding: 10px; text-align: left; }
        th { background: #eee; }
    </style>
</head>
<body>

<h1>Employee Management System</h1>

<p>
    <a href="${pageContext.request.contextPath}/employees/new">Add an employee</a>
</p>

<table>
    <thead>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Department</th>
        <th>Job Title</th>
        <th>Actions</th>
    </tr>
    </thead>

    <tbody>
    <c:forEach var="employee" items="${employees}">
        <tr>
            <td>${employee.id}</td>
            <td><c:out value="${employee.name}"/></td>
            <td><c:out value="${employee.email}"/></td>
            <td><c:out value="${employee.department}"/></td>
            <td><c:out value="${employee.jobTitle}"/></td>
            <td>
                <a href="${pageContext.request.contextPath}/employees/edit/${employee.id}">
                    Edit
                </a>
                |
                <a href="${pageContext.request.contextPath}/employees/delete/${employee.id}"
                   onclick="return confirm('Delete this employee?')">
                    Delete
                </a>
            </td>
        </tr>
    </c:forEach>
    </tbody>
</table>

</body>
</html>
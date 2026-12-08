<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employee Details</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 40px auto; }
        label { display: block; margin-top: 15px; }
        input { box-sizing: border-box; width: 100%; padding: 9px; margin-top: 5px; }
        button { margin-top: 20px; padding: 10px 16px; }
    </style>
</head>
<body>

<h1>Add or Edit Employee</h1>

<form action="${pageContext.request.contextPath}/employees/save" method="post">
    <input type="hidden" name="id" value="${employee.id}">

    <label for="name">Name</label>
    <input id="name" name="name"
           value="<c:out value='${employee.name}'/>" required>

    <label for="email">Email</label>
    <input id="email" name="email" type="email"
           value="<c:out value='${employee.email}'/>" required>

    <label for="department">Department</label>
    <input id="department" name="department"
           value="<c:out value='${employee.department}'/>" required>

    <label for="jobTitle">Job title</label>
    <input id="jobTitle" name="jobTitle"
           value="<c:out value='${employee.jobTitle}'/>" required>

    <button type="submit">Save employee</button>
</form>

<p>
    <a href="${pageContext.request.contextPath}/employees">
        Back to employee list
    </a>
</p>

</body>
</html>
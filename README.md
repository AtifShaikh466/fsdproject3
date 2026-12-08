# Employee Management System

A simple web application for managing employee records.

## Features

- Add an employee
- View all employees
- Edit employee details
- Delete an employee

Each employee record includes a name, email, department, and job title.

## Technologies

- Java 21
- Spring Boot and Spring MVC
- Java Servlet
- JSP
- Spring Data JPA
- MySQL
- Maven

## Requirements

- JDK 21
- MySQL Server
- IntelliJ IDEA

## Database setup

Create the database in MySQL:

```sql
CREATE DATABASE employee_db;
```

Then update `src/main/resources/application.properties` with your local MySQL username and password. Do not upload your real database password to GitHub.

The application uses port `8082` and creates the employee table automatically when it starts.

## Run the project

1. Open the project in IntelliJ IDEA.
2. Wait for Maven to load the dependencies.
3. Make sure MySQL is running and `employee_db` exists.
4. Run `EmployeeManagementApplication.java`.
5. Open [http://localhost:8082/employees](http://localhost:8082/employees) in a browser.

Click **Add an employee** to create a record.

## Project structure

```text
src/main/java/org/example       Java application, Servlet, and JPA classes
src/main/resources               Application configuration
src/main/webapp/WEB-INF/jsp      JSP pages
pom.xml                          Maven dependencies
```

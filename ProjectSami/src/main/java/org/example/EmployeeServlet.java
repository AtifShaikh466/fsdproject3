package org.example;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public class EmployeeServlet extends HttpServlet {

    private final EmployeeService employeeService;

    public EmployeeServlet(EmployeeService employeeService) {
        this.employeeService = employeeService;
    }

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws ServletException, IOException {

        String path = request.getPathInfo();

        if (path == null || path.equals("/")) {
            request.setAttribute("employees", employeeService.findAll());
            request.getRequestDispatcher("/WEB-INF/jsp/employees.jsp")
                    .forward(request, response);
            return;
        }

        if (path.equals("/new")) {
            request.setAttribute("employee", new Employee());
            request.getRequestDispatcher("/WEB-INF/jsp/employee-form.jsp")
                    .forward(request, response);
            return;
        }

        if (path.startsWith("/edit/")) {
            Long id = Long.parseLong(path.substring("/edit/".length()));
            Employee employee = employeeService.findById(id).orElse(null);

            if (employee == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            request.setAttribute("employee", employee);
            request.getRequestDispatcher("/WEB-INF/jsp/employee-form.jsp")
                    .forward(request, response);
            return;
        }

        if (path.startsWith("/delete/")) {
            Long id = Long.parseLong(path.substring("/delete/".length()));
            employeeService.deleteById(id);
            response.sendRedirect(request.getContextPath() + "/employees");
            return;
        }

        response.sendError(HttpServletResponse.SC_NOT_FOUND);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response
    ) throws IOException {

        request.setCharacterEncoding("UTF-8");

        String idValue = request.getParameter("id");
        Employee employee = new Employee();

        if (idValue != null && !idValue.isBlank()) {
            employee.setId(Long.parseLong(idValue));
        }

        employee.setName(request.getParameter("name"));
        employee.setEmail(request.getParameter("email"));
        employee.setDepartment(request.getParameter("department"));
        employee.setJobTitle(request.getParameter("jobTitle"));

        employeeService.save(employee);

        response.sendRedirect(request.getContextPath() + "/employees");
    }
}
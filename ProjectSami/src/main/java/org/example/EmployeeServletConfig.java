package org.example;

import org.springframework.boot.web.servlet.ServletRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class EmployeeServletConfig {

    @Bean
    public ServletRegistrationBean<EmployeeServlet> employeeServlet(
            EmployeeService employeeService) {

        return new ServletRegistrationBean<>(
                new EmployeeServlet(employeeService),
                "/employees/*"
        );
    }
}
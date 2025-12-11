package com.pawfood.config;

import org.springframework.boot.web.servlet.ServletComponentScan;
import org.springframework.context.annotation.Configuration;

/**
 * Configuration để enable Servlet Annotations
 * Spring Boot sẽ tự động scan và register các @WebServlet
 */
@Configuration
@ServletComponentScan(basePackages = "com.pawfood.servlet")
public class ServletConfig {
    // Spring Boot sẽ tự động scan các @WebServlet trong package com.pawfood.servlet
}

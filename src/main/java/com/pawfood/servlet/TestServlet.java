package com.pawfood.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/test")
public class TestServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Test data
        request.setAttribute("message", "Spring Boot + JSP + Tailwind CSS hoạt động tốt!");
        request.setAttribute("serverTime", new java.util.Date().toString());

        // Forward to JSP
        request.getRequestDispatcher("/WEB-INF/views/test.jsp").forward(request, response);
    }
}

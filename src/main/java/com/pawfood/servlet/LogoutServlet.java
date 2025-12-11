package com.pawfood.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.logging.Logger;

/**
 * LogoutServlet - Đăng xuất
 * URL: /logout
 * POST: Xóa session và redirect về trang chủ
 */
@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(LogoutServlet.class.getName());

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Logout should only be POST for security
        // But allow GET for convenience
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession(false);

            if (session != null) {
                String userEmail = null;
                Object userObj = session.getAttribute("user");
                if (userObj != null) {
                    userEmail = userObj.toString();
                }

                // Invalidate session
                session.invalidate();

                LOGGER.info("Đăng xuất thành công: " + userEmail);
            }

            // Redirect to home page
            response.sendRedirect(request.getContextPath() + "/");

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi đăng xuất: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/");
        }
    }
}

package com.pawfood.servlet;

import com.pawfood.model.User;
import com.pawfood.service.AuthService;
import org.springframework.context.ApplicationContext;
import org.springframework.web.context.support.WebApplicationContextUtils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.logging.Logger;

/**
 * LoginServlet - Đăng nhập
 * URL: /login
 * GET: Hiển thị form đăng nhập
 * POST: Xử lý đăng nhập
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(LoginServlet.class.getName());

    private AuthService authService;

    @Override
    public void init() throws ServletException {
        super.init();
        ApplicationContext context = WebApplicationContextUtils
                .getWebApplicationContext(getServletContext());
        this.authService = context.getBean(AuthService.class);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Nếu user đã đăng nhập, redirect về trang chủ
        if (request.getSession().getAttribute("user") != null) {
            response.sendRedirect(request.getContextPath() + "/");
            return;
        }

        // Kiểm tra có success message từ registration không
        HttpSession session = request.getSession();
        String successMessage = (String) session.getAttribute("successMessage");
        if (successMessage != null) {
            request.setAttribute("successMessage", successMessage);
            session.removeAttribute("successMessage");
        }

        request.setAttribute("pageTitle", "Đăng nhập");
        request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Lấy thông tin từ form
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String redirectUrl = request.getParameter("redirect");

            // Validate input
            if (email == null || email.trim().isEmpty()) {
                request.setAttribute("error", "Email không được để trống");
                request.setAttribute("email", email);
                forwardToLoginPage(request, response);
                return;
            }

            if (password == null || password.trim().isEmpty()) {
                request.setAttribute("error", "Mật khẩu không được để trống");
                request.setAttribute("email", email);
                forwardToLoginPage(request, response);
                return;
            }

            // Đăng nhập
            User user = authService.login(email.trim(), password);

            if (user != null) {
                // Đăng nhập thành công
                LOGGER.info("Đăng nhập thành công: " + email);

                // Lưu user vào session
                HttpSession session = request.getSession();
                session.setAttribute("user", user);
                session.setAttribute("userId", user.getId());
                session.setAttribute("userRole", user.getRole());

                // Redirect theo role
                if ("admin".equalsIgnoreCase(user.getRole())) {
                    // Admin -> redirect về admin dashboard
                    response.sendRedirect(request.getContextPath() + "/admin/dashboard");
                } else if (redirectUrl != null && !redirectUrl.isEmpty()) {
                    // Customer -> redirect về trang trước đó
                    response.sendRedirect(redirectUrl);
                } else {
                    // Customer -> redirect về trang chủ
                    response.sendRedirect(request.getContextPath() + "/");
                }
            } else {
                // Đăng nhập thất bại
                request.setAttribute("error", "Email hoặc mật khẩu không đúng");
                request.setAttribute("email", email);
                forwardToLoginPage(request, response);
            }

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi đăng nhập: " + e.getMessage());
            request.setAttribute("error", "Có lỗi xảy ra, vui lòng thử lại sau");
            forwardToLoginPage(request, response);
        }
    }

    /**
     * Helper method để forward về trang login
     */
    private void forwardToLoginPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("pageTitle", "Đăng nhập");
        request.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(request, response);
    }
}

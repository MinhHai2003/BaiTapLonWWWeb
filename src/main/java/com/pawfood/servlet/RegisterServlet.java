package com.pawfood.servlet;

import com.pawfood.model.User;
import com.pawfood.service.AuthService;
import com.pawfood.service.EmailService;
import org.springframework.context.ApplicationContext;
import org.springframework.web.context.support.WebApplicationContextUtils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.logging.Logger;

/**
 * RegisterServlet - Đăng ký tài khoản
 * URL: /register
 * GET: Hiển thị form đăng ký
 * POST: Xử lý đăng ký
 */
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(RegisterServlet.class.getName());

    private AuthService authService;
    private EmailService emailService;

    @Override
    public void init() throws ServletException {
        super.init();
        ApplicationContext context = WebApplicationContextUtils
                .getWebApplicationContext(getServletContext());
        this.authService = context.getBean(AuthService.class);
        this.emailService = context.getBean(EmailService.class);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Nếu user đã đăng nhập, redirect về trang chủ
        if (request.getSession().getAttribute("user") != null) {
            response.sendRedirect(request.getContextPath() + "/");
            return;
        }

        request.setAttribute("pageTitle", "Đăng ký");
        request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Lấy thông tin từ form
            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String confirmPassword = request.getParameter("confirmPassword");
            String fullName = request.getParameter("fullName");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");

            // Validate input
            if (email == null || email.trim().isEmpty()) {
                request.setAttribute("error", "Email không được để trống");
                forwardToRegisterPage(request, response);
                return;
            }

            if (!authService.isValidEmail(email)) {
                request.setAttribute("error", "Email không hợp lệ");
                forwardToRegisterPage(request, response);
                return;
            }

            if (password == null || password.trim().isEmpty()) {
                request.setAttribute("error", "Mật khẩu không được để trống");
                forwardToRegisterPage(request, response);
                return;
            }

            if (!authService.isValidPassword(password)) {
                request.setAttribute("error", "Mật khẩu phải có ít nhất 6 ký tự");
                forwardToRegisterPage(request, response);
                return;
            }

            if (confirmPassword == null || !password.equals(confirmPassword)) {
                request.setAttribute("error", "Xác nhận mật khẩu không khớp");
                forwardToRegisterPage(request, response);
                return;
            }

            if (fullName == null || fullName.trim().isEmpty()) {
                request.setAttribute("error", "Họ tên không được để trống");
                forwardToRegisterPage(request, response);
                return;
            }

            // Tạo user object
            User user = new User();
            user.setEmail(email.trim());
            user.setPassword(password);
            user.setFullName(fullName.trim());
            user.setPhone(phone != null ? phone.trim() : null);
            user.setAddress(address != null ? address.trim() : null);
            user.setRole("customer");

            // Đăng ký
            User registeredUser = authService.register(user);

            if (registeredUser != null) {
                // Đăng ký thành công
                LOGGER.info("Đăng ký thành công cho email: " + email);

                // Gửi email chào mừng
                try {
                    emailService.sendWelcomeEmail(email, fullName);
                    LOGGER.info("Đã gửi email chào mừng đến: " + email);
                } catch (Exception e) {
                    LOGGER.warning("Không thể gửi email chào mừng: " + e.getMessage());
                    // Không throw exception, vẫn cho phép đăng ký thành công
                }

                // Set success message vào session để hiển thị ở trang login
                request.getSession().setAttribute("successMessage",
                    "Đăng ký thành công! Chúng tôi đã gửi email xác nhận. Vui lòng đăng nhập để tiếp tục.");

                // Redirect to login page
                response.sendRedirect(request.getContextPath() + "/login");
            } else {
                // Đăng ký thất bại (email đã tồn tại hoặc lỗi khác)
                request.setAttribute("error", "Đăng ký thất bại. Email có thể đã được sử dụng.");
                forwardToRegisterPage(request, response);
            }

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi đăng ký: " + e.getMessage());
            request.setAttribute("error", "Có lỗi xảy ra, vui lòng thử lại sau");
            forwardToRegisterPage(request, response);
        }
    }

    /**
     * Helper method để forward về trang register với data cũ
     */
    private void forwardToRegisterPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Giữ lại dữ liệu đã nhập (trừ password)
        request.setAttribute("email", request.getParameter("email"));
        request.setAttribute("fullName", request.getParameter("fullName"));
        request.setAttribute("phone", request.getParameter("phone"));
        request.setAttribute("address", request.getParameter("address"));
        request.setAttribute("pageTitle", "Đăng ký");

        request.getRequestDispatcher("/WEB-INF/views/register.jsp").forward(request, response);
    }
}

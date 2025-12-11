package com.pawfood.servlet.admin;

import com.pawfood.model.User;
import com.pawfood.repository.UserRepository;
import org.springframework.context.ApplicationContext;
import org.springframework.web.context.support.WebApplicationContextUtils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * AdminUserEditServlet - Form sửa người dùng
 * GET: Hiển thị form (KHÔNG hiển thị password)
 * POST: Update user info
 */
@WebServlet("/admin/user/edit")
public class AdminUserEditServlet extends HttpServlet {

    private UserRepository userRepository;

    @Override
    public void init() throws ServletException {
        super.init();
        ApplicationContext context = WebApplicationContextUtils
                .getWebApplicationContext(getServletContext());
        this.userRepository = context.getBean(UserRepository.class);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String idParam = request.getParameter("id");

            if (idParam == null || idParam.trim().isEmpty()) {
                request.setAttribute("error", "ID người dùng không hợp lệ");
                request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
                return;
            }

            Integer userId = Integer.parseInt(idParam);
            User user = userRepository.findById(userId);

            if (user == null) {
                request.setAttribute("error", "Không tìm thấy người dùng với ID: " + userId);
                request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
                return;
            }

            // KHÔNG gửi password sang view
            user.setPassword(null);

            request.setAttribute("user", user);

            // Forward to JSP
            request.getRequestDispatcher("/WEB-INF/views/admin/user-form.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Không thể tải thông tin người dùng: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            // Get form data
            String idParam = request.getParameter("id");
            String email = request.getParameter("email");
            String fullName = request.getParameter("fullName");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");
            String role = request.getParameter("role");

            // Validate
            if (idParam == null || idParam.trim().isEmpty()) {
                throw new IllegalArgumentException("ID người dùng không hợp lệ");
            }

            if (email == null || email.trim().isEmpty()) {
                throw new IllegalArgumentException("Email không được để trống");
            }

            if (fullName == null || fullName.trim().isEmpty()) {
                throw new IllegalArgumentException("Họ tên không được để trống");
            }

            Integer userId = Integer.parseInt(idParam);
            User user = userRepository.findById(userId);

            if (user == null) {
                throw new IllegalArgumentException("Không tìm thấy người dùng với ID: " + userId);
            }

            // Update user info (KHÔNG update password ở đây)
            user.setEmail(email);
            user.setFullName(fullName);
            user.setPhone(phone);
            user.setAddress(address);

            // Only admin can change role
            if (role != null && !role.trim().isEmpty()) {
                user.setRole(role);
            }

            boolean success = userRepository.update(user);

            if (success) {
                response.sendRedirect(request.getContextPath() + "/admin/users?success=update");
            } else {
                throw new Exception("Không thể cập nhật thông tin người dùng. Email có thể đã tồn tại.");
            }

        } catch (IllegalArgumentException e) {
            request.setAttribute("error", e.getMessage());
            doGet(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Có lỗi xảy ra: " + e.getMessage());
            doGet(request, response);
        }
    }
}

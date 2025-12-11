package com.pawfood.servlet;

import com.pawfood.model.User;
import com.pawfood.repository.UserRepository;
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
 * ProfileServlet - Thông tin cá nhân
 * URL: /profile
 * GET: Hiển thị thông tin cá nhân
 * POST: Cập nhật thông tin cá nhân
 */
@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(ProfileServlet.class.getName());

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
            HttpSession session = request.getSession();

            // Kiểm tra user đã đăng nhập chưa
            User user = (User) session.getAttribute("user");
            if (user == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }

            // Lấy thông tin user mới nhất từ database
            User currentUser = userRepository.findById(user.getId());
            if (currentUser == null) {
                session.invalidate();
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }

            // Set attributes
            request.setAttribute("user", currentUser);
            request.setAttribute("pageTitle", "Thông tin cá nhân");

            // Forward to profile.jsp
            request.getRequestDispatcher("/WEB-INF/views/profile.jsp").forward(request, response);

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi hiển thị trang profile: " + e.getMessage());
            request.setAttribute("error", "Không thể tải thông tin cá nhân");
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();

            // Kiểm tra user đã đăng nhập chưa
            User sessionUser = (User) session.getAttribute("user");
            if (sessionUser == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }

            // Lấy thông tin từ form
            String fullName = request.getParameter("fullName");
            String phone = request.getParameter("phone");
            String address = request.getParameter("address");

            // Validate input
            if (fullName == null || fullName.trim().isEmpty()) {
                request.setAttribute("error", "Họ tên không được để trống");
                forwardToProfilePage(request, response, sessionUser);
                return;
            }

            // Lấy thông tin user hiện tại từ database
            User user = userRepository.findById(sessionUser.getId());
            if (user == null) {
                session.invalidate();
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }

            // Cập nhật thông tin
            user.setFullName(fullName.trim());
            user.setPhone(phone != null ? phone.trim() : null);
            user.setAddress(address != null ? address.trim() : null);

            // Lưu vào database
            boolean updated = userRepository.update(user);

            if (updated) {
                // Cập nhật thông tin trong session
                session.setAttribute("user", user);

                // Set success message
                request.setAttribute("successMessage", "Cập nhật thông tin thành công!");
                request.setAttribute("user", user);
                request.setAttribute("pageTitle", "Thông tin cá nhân");

                LOGGER.info("Cập nhật thông tin user thành công: " + user.getEmail());
            } else {
                request.setAttribute("error", "Không thể cập nhật thông tin. Vui lòng thử lại.");
                forwardToProfilePage(request, response, user);
                return;
            }

            // Forward to profile.jsp
            request.getRequestDispatcher("/WEB-INF/views/profile.jsp").forward(request, response);

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi cập nhật profile: " + e.getMessage());
            request.setAttribute("error", "Có lỗi xảy ra khi cập nhật thông tin");
            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("user");
            forwardToProfilePage(request, response, user);
        }
    }

    /**
     * Helper method để forward về trang profile với data
     */
    private void forwardToProfilePage(HttpServletRequest request, HttpServletResponse response, User user)
            throws ServletException, IOException {
        request.setAttribute("user", user);
        request.setAttribute("pageTitle", "Thông tin cá nhân");

        // Giữ lại dữ liệu đã nhập
        request.setAttribute("fullName", request.getParameter("fullName"));
        request.setAttribute("phone", request.getParameter("phone"));
        request.setAttribute("address", request.getParameter("address"));

        request.getRequestDispatcher("/WEB-INF/views/profile.jsp").forward(request, response);
    }
}

package com.pawfood.servlet.admin;

import com.pawfood.repository.UserRepository;
import org.springframework.context.ApplicationContext;
import org.springframework.web.context.support.WebApplicationContextUtils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

/**
 * AdminUserDeleteServlet - Xóa người dùng
 * POST: Xóa user (kiểm tra constraint - chưa có đơn hàng)
 * Response: JSON
 */
@WebServlet("/admin/user/delete")
public class AdminUserDeleteServlet extends HttpServlet {

    private UserRepository userRepository;

    @Override
    public void init() throws ServletException {
        super.init();
        ApplicationContext context = WebApplicationContextUtils
                .getWebApplicationContext(getServletContext());
        this.userRepository = context.getBean(UserRepository.class);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");
        PrintWriter out = response.getWriter();

        try {
            String idParam = request.getParameter("id");

            if (idParam == null || idParam.trim().isEmpty()) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                out.println("{\"success\": false, \"message\": \"ID người dùng không hợp lệ\"}");
                return;
            }

            Integer userId = Integer.parseInt(idParam);

            // Kiểm tra constraint: User đã đặt hàng chưa?
            boolean canDelete = userRepository.canDelete(userId);

            if (!canDelete) {
                response.setStatus(HttpServletResponse.SC_CONFLICT);
                out.println("{\"success\": false, \"message\": \"Không thể xóa người dùng đã từng đặt hàng\"}");
                return;
            }

            // Xóa user
            boolean deleted = userRepository.delete(userId);

            if (deleted) {
                out.println("{\"success\": true, \"message\": \"Xóa người dùng thành công\"}");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                out.println("{\"success\": false, \"message\": \"Không thể xóa người dùng\"}");
            }

        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.println("{\"success\": false, \"message\": \"ID người dùng không hợp lệ\"}");
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.println("{\"success\": false, \"message\": \"Có lỗi xảy ra: " + e.getMessage() + "\"}");
        }
    }
}

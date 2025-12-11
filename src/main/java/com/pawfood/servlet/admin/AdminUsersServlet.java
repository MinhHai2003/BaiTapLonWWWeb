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
import java.util.List;

/**
 * AdminUsersServlet - Quản lý danh sách người dùng
 * GET: Danh sách users với search
 */
@WebServlet("/admin/users")
public class AdminUsersServlet extends HttpServlet {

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
            String search = request.getParameter("search");

            List<User> users;

            if (search != null && !search.trim().isEmpty()) {
                // Search users
                users = userRepository.search(search.trim());
            } else {
                // Get all users
                users = userRepository.findAll();
            }

            // Set attributes
            request.setAttribute("users", users);
            request.setAttribute("search", search);

            // Forward to JSP
            request.getRequestDispatcher("/WEB-INF/views/admin/users-list.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Không thể tải danh sách người dùng: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
        }
    }
}

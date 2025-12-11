package com.pawfood.filter;

import com.pawfood.model.User;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 * AdminAuthFilter - Bảo mật tất cả admin routes
 *
 * Kiểm tra:
 * - User đã đăng nhập chưa
 * - User có role "admin" không
 * - Nếu không => redirect to login hoặc 403
 */
@WebFilter("/admin/*")
public class AdminAuthFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Initialization code if needed
    }

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        // Lấy session
        HttpSession session = httpRequest.getSession(false);

        // Kiểm tra user đã đăng nhập chưa
        if (session == null || session.getAttribute("user") == null) {
            // Chưa đăng nhập => redirect to login
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/login?redirect="
                + httpRequest.getRequestURI());
            return;
        }

        // Lấy user từ session
        User user = (User) session.getAttribute("user");

        // Kiểm tra có phải admin không
        if (user.getRole() == null || !user.getRole().equalsIgnoreCase("admin")) {
            // Không phải admin => trả về 403 Forbidden
            httpResponse.setContentType("text/html;charset=UTF-8");
            httpResponse.setStatus(HttpServletResponse.SC_FORBIDDEN);
            httpResponse.getWriter().println("<!DOCTYPE html>");
            httpResponse.getWriter().println("<html>");
            httpResponse.getWriter().println("<head>");
            httpResponse.getWriter().println("<title>Truy cập bị từ chối</title>");
            httpResponse.getWriter().println("<script src=\"https://cdn.tailwindcss.com\"></script>");
            httpResponse.getWriter().println("</head>");
            httpResponse.getWriter().println("<body class=\"bg-gray-50\">");
            httpResponse.getWriter().println("<div class=\"min-h-screen flex items-center justify-center\">");
            httpResponse.getWriter().println("<div class=\"bg-white rounded-lg shadow-sm border border-gray-200 p-8 text-center max-w-md\">");
            httpResponse.getWriter().println("<h1 class=\"text-2xl font-semibold text-gray-900 mb-4\">Truy cập bị từ chối</h1>");
            httpResponse.getWriter().println("<p class=\"text-gray-600 mb-6\">Bạn không có quyền truy cập vào khu vực quản trị.</p>");
            httpResponse.getWriter().println("<a href=\"" + httpRequest.getContextPath() + "/\" class=\"bg-blue-600 text-white px-4 py-2 rounded-md hover:bg-blue-700 transition-colors inline-block\">Về trang chủ</a>");
            httpResponse.getWriter().println("</div>");
            httpResponse.getWriter().println("</div>");
            httpResponse.getWriter().println("</body>");
            httpResponse.getWriter().println("</html>");
            return;
        }

        // User hợp lệ => cho phép truy cập
        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {
        // Cleanup code if needed
    }
}

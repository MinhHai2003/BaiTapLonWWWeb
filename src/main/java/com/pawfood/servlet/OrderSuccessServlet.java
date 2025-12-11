package com.pawfood.servlet;

import com.pawfood.model.Order;
import com.pawfood.model.User;
import com.pawfood.service.OrderService;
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
 * OrderSuccessServlet - Thông báo đặt hàng thành công
 * URL: /order-success
 * GET: Hiển thị thông báo đặt hàng thành công (?orderId=1)
 */
@WebServlet("/order-success")
public class OrderSuccessServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(OrderSuccessServlet.class.getName());

    private OrderService orderService;

    @Override
    public void init() throws ServletException {
        super.init();
        ApplicationContext context = WebApplicationContextUtils
                .getWebApplicationContext(getServletContext());
        this.orderService = context.getBean(OrderService.class);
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

            // Lấy orderId từ parameter
            String orderIdParam = request.getParameter("orderId");
            if (orderIdParam == null || orderIdParam.isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/");
                return;
            }

            Integer orderId;
            try {
                orderId = Integer.parseInt(orderIdParam);
            } catch (NumberFormatException e) {
                LOGGER.warning("Order ID không hợp lệ: " + orderIdParam);
                response.sendRedirect(request.getContextPath() + "/");
                return;
            }

            // Lấy thông tin order
            Order order = orderService.getOrderById(orderId);
            if (order == null) {
                request.setAttribute("error", "Không tìm thấy đơn hàng");
                response.sendRedirect(request.getContextPath() + "/");
                return;
            }

            // Kiểm tra order có thuộc về user này không
            if (!order.getUserId().equals(user.getId())) {
                LOGGER.warning("User " + user.getId() + " cố gắng truy cập order " + orderId + " của user khác");
                response.sendRedirect(request.getContextPath() + "/");
                return;
            }

            // Lấy success message từ session (nếu có)
            String successMessage = (String) session.getAttribute("successMessage");
            if (successMessage != null) {
                request.setAttribute("successMessage", successMessage);
                session.removeAttribute("successMessage");
            }

            // Set attributes
            request.setAttribute("order", order);
            request.setAttribute("pageTitle", "Đặt hàng thành công");

            // Forward to order-success.jsp
            request.getRequestDispatcher("/WEB-INF/views/order-success.jsp").forward(request, response);

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi hiển thị trang order success: " + e.getMessage());
            response.sendRedirect(request.getContextPath() + "/");
        }
    }
}

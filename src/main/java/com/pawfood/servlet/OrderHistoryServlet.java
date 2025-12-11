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
import java.util.List;
import java.util.logging.Logger;

/**
 * OrderHistoryServlet - Lịch sử đơn hàng
 * URL: /orders
 * GET: Hiển thị danh sách đơn hàng của user
 *      - Hỗ trợ xem chi tiết (?id=1)
 */
@WebServlet("/orders")
public class OrderHistoryServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(OrderHistoryServlet.class.getName());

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

            // Kiểm tra có xem chi tiết order không
            String orderIdParam = request.getParameter("id");

            if (orderIdParam != null && !orderIdParam.isEmpty()) {
                // Xem chi tiết order
                try {
                    Integer orderId = Integer.parseInt(orderIdParam);
                    Order order = orderService.getOrderById(orderId);

                    if (order == null) {
                        request.setAttribute("error", "Không tìm thấy đơn hàng");
                        response.sendRedirect(request.getContextPath() + "/orders");
                        return;
                    }

                    // Kiểm tra order có thuộc về user này không
                    if (!order.getUserId().equals(user.getId())) {
                        LOGGER.warning("User " + user.getId() + " cố gắng truy cập order " + orderId + " của user khác");
                        request.setAttribute("error", "Bạn không có quyền xem đơn hàng này");
                        response.sendRedirect(request.getContextPath() + "/orders");
                        return;
                    }

                    // Set attributes cho order detail
                    request.setAttribute("order", order);
                    request.setAttribute("pageTitle", "Chi tiết đơn hàng #" + orderId);

                    // Forward to order-detail.jsp
                    request.getRequestDispatcher("/WEB-INF/views/order-detail.jsp").forward(request, response);

                } catch (NumberFormatException e) {
                    LOGGER.warning("Order ID không hợp lệ: " + orderIdParam);
                    response.sendRedirect(request.getContextPath() + "/orders");
                }
            } else {
                // Hiển thị danh sách orders
                List<Order> orders = orderService.getOrdersByUserId(user.getId());

                // Set attributes
                request.setAttribute("orders", orders);
                request.setAttribute("pageTitle", "Đơn hàng của tôi");

                // Forward to order-history.jsp
                request.getRequestDispatcher("/WEB-INF/views/order-history.jsp").forward(request, response);
            }

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi hiển thị lịch sử đơn hàng: " + e.getMessage());
            request.setAttribute("error", "Không thể tải lịch sử đơn hàng");
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}

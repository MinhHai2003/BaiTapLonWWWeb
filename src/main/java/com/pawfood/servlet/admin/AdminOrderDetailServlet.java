package com.pawfood.servlet.admin;

import com.pawfood.model.Order;
import com.pawfood.service.OrderService;
import org.springframework.context.ApplicationContext;
import org.springframework.web.context.support.WebApplicationContextUtils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * AdminOrderDetailServlet - Chi tiết đơn hàng
 * GET: Chi tiết đơn hàng (?id=1)
 * POST: Update order status, update order items
 */
@WebServlet("/admin/order")
public class AdminOrderDetailServlet extends HttpServlet {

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
            String idParam = request.getParameter("id");

            if (idParam == null || idParam.trim().isEmpty()) {
                request.setAttribute("error", "ID đơn hàng không hợp lệ");
                request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
                return;
            }

            Integer orderId = Integer.parseInt(idParam);
            Order order = orderService.getOrderById(orderId);

            if (order == null) {
                request.setAttribute("error", "Không tìm thấy đơn hàng với ID: " + orderId);
                request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
                return;
            }

            request.setAttribute("order", order);

            // Forward to JSP
            request.getRequestDispatcher("/WEB-INF/views/admin/order-detail.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Không thể tải chi tiết đơn hàng: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            String action = request.getParameter("action");
            String idParam = request.getParameter("id");

            if (idParam == null || idParam.trim().isEmpty()) {
                throw new IllegalArgumentException("ID đơn hàng không hợp lệ");
            }

            Integer orderId = Integer.parseInt(idParam);

            if ("updateStatus".equals(action)) {
                // Update order status
                String status = request.getParameter("status");

                if (status == null || status.trim().isEmpty()) {
                    throw new IllegalArgumentException("Trạng thái không hợp lệ");
                }

                boolean success = orderService.updateOrderStatus(orderId, status);

                if (success) {
                    response.sendRedirect(request.getContextPath() + "/admin/order?id=" + orderId + "&success=updateStatus");
                } else {
                    throw new Exception("Không thể cập nhật trạng thái đơn hàng");
                }

            } else if ("updateItem".equals(action)) {
                // Update order item quantity
                String itemIdParam = request.getParameter("itemId");
                String quantityParam = request.getParameter("quantity");

                if (itemIdParam == null || quantityParam == null) {
                    throw new IllegalArgumentException("Thông tin không hợp lệ");
                }

                Integer itemId = Integer.parseInt(itemIdParam);
                int quantity = Integer.parseInt(quantityParam);

                if (quantity < 0) {
                    throw new IllegalArgumentException("Số lượng phải >= 0");
                }

                boolean success = orderService.updateOrderItem(itemId, quantity);

                if (success) {
                    response.sendRedirect(request.getContextPath() + "/admin/order?id=" + orderId + "&success=updateItem");
                } else {
                    throw new Exception("Không thể cập nhật sản phẩm trong đơn hàng");
                }

            } else {
                throw new IllegalArgumentException("Hành động không hợp lệ");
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

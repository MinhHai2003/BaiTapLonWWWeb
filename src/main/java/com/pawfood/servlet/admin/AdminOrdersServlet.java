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
import java.util.List;

/**
 * AdminOrdersServlet - Quản lý danh sách đơn hàng
 * GET: Danh sách orders (sắp xếp theo ngày DESC) với search và filter by status
 */
@WebServlet("/admin/orders")
public class AdminOrdersServlet extends HttpServlet {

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
            String search = request.getParameter("search");
            String status = request.getParameter("status");

            List<Order> orders;

            if (search != null && !search.trim().isEmpty()) {
                // Search orders
                orders = orderService.searchOrders(search.trim());
            } else if (status != null && !status.trim().isEmpty()) {
                // Filter by status
                orders = orderService.getOrdersByStatus(status);
            } else {
                // Get all orders (sorted by date DESC)
                orders = orderService.getAllOrders();
            }

            // Set attributes
            request.setAttribute("orders", orders);
            request.setAttribute("search", search);
            request.setAttribute("selectedStatus", status);

            // Forward to JSP
            request.getRequestDispatcher("/WEB-INF/views/admin/orders-list.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Không thể tải danh sách đơn hàng: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
        }
    }
}

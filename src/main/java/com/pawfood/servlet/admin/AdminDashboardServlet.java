package com.pawfood.servlet.admin;

import com.pawfood.model.Order;
import com.pawfood.service.OrderService;
import com.pawfood.service.ProductService;
import com.pawfood.service.CategoryService;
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
 * AdminDashboardServlet - Admin Dashboard với statistics
 * GET: Statistics (total users, products, orders, revenue), recent orders, low stock alerts
 */
@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private OrderService orderService;
    private ProductService productService;
    private CategoryService categoryService;
    private UserRepository userRepository;

    @Override
    public void init() throws ServletException {
        super.init();
        ApplicationContext context = WebApplicationContextUtils
                .getWebApplicationContext(getServletContext());
        this.orderService = context.getBean(OrderService.class);
        this.productService = context.getBean(ProductService.class);
        this.categoryService = context.getBean(CategoryService.class);
        this.userRepository = context.getBean(UserRepository.class);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Statistics
            int totalUsers = userRepository.countAll();
            int totalCustomers = userRepository.countByRole("customer");
            int totalProducts = productService.countAllProducts();
            int totalCategories = categoryService.countAllCategories();
            int totalOrders = orderService.countAllOrders();
            int pendingOrders = orderService.countOrdersByStatus("pending");
            int processingOrders = orderService.countOrdersByStatus("processing");
            int completedOrders = orderService.countOrdersByStatus("completed");
            int cancelledOrders = orderService.countOrdersByStatus("cancelled");
            Double totalRevenue = orderService.getTotalRevenue();

            // Recent orders (10 latest)
            List<Order> recentOrders = orderService.getRecentOrders(10);

            // Low stock products (quantity < 10)
            // TODO: Implement getLowStockProducts method in ProductService
            // List<Product> lowStockProducts = productService.getLowStockProducts(10);

            // Set attributes
            request.setAttribute("totalUsers", totalUsers);
            request.setAttribute("totalCustomers", totalCustomers);
            request.setAttribute("totalProducts", totalProducts);
            request.setAttribute("totalCategories", totalCategories);
            request.setAttribute("totalOrders", totalOrders);
            request.setAttribute("pendingOrders", pendingOrders);
            request.setAttribute("processingOrders", processingOrders);
            request.setAttribute("completedOrders", completedOrders);
            request.setAttribute("cancelledOrders", cancelledOrders);
            request.setAttribute("totalRevenue", totalRevenue != null ? totalRevenue : 0.0);
            request.setAttribute("recentOrders", recentOrders);
            // request.setAttribute("lowStockProducts", lowStockProducts);

            // Forward to JSP
            request.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Không thể tải dữ liệu dashboard: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
        }
    }
}

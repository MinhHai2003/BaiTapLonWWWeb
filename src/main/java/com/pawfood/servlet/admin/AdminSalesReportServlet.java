package com.pawfood.servlet.admin;

import com.pawfood.service.OrderService;
import org.springframework.context.ApplicationContext;
import org.springframework.web.context.support.WebApplicationContextUtils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/reports/sales")
public class AdminSalesReportServlet extends HttpServlet {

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

        // TODO: Implement real sales report data
        // For now, just forward to JSP with sample data
        request.setAttribute("totalRevenue", 25600000.0);
        request.setAttribute("totalOrders", 68);
        request.setAttribute("avgOrderValue", 376470.0);
        request.setAttribute("todayRevenue", 1250000.0);

        request.getRequestDispatcher("/WEB-INF/views/admin/sales-report.jsp").forward(request, response);
    }
}

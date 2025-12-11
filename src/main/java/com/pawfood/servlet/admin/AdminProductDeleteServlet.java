package com.pawfood.servlet.admin;

import com.pawfood.service.ProductService;
import com.pawfood.repository.OrderItemRepository;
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
 * AdminProductDeleteServlet - Xóa sản phẩm
 * POST: Xóa sản phẩm (kiểm tra constraint - không có trong order)
 * Response: JSON
 */
@WebServlet("/admin/product/delete")
public class AdminProductDeleteServlet extends HttpServlet {

    private ProductService productService;
    private OrderItemRepository orderItemRepository;

    @Override
    public void init() throws ServletException {
        super.init();
        ApplicationContext context = WebApplicationContextUtils
                .getWebApplicationContext(getServletContext());
        this.productService = context.getBean(ProductService.class);
        this.orderItemRepository = context.getBean(OrderItemRepository.class);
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
                out.println("{\"success\": false, \"message\": \"ID sản phẩm không hợp lệ\"}");
                return;
            }

            Integer productId = Integer.parseInt(idParam);

            // Kiểm tra constraint: Sản phẩm đã có trong order chưa?
            boolean existsInOrders = orderItemRepository.existsByProductId(productId);

            if (existsInOrders) {
                response.setStatus(HttpServletResponse.SC_CONFLICT);
                out.println("{\"success\": false, \"message\": \"Không thể xóa sản phẩm đã có trong đơn hàng\"}");
                return;
            }

            // Xóa sản phẩm
            boolean deleted = productService.deleteProduct(productId);

            if (deleted) {
                out.println("{\"success\": true, \"message\": \"Xóa sản phẩm thành công\"}");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                out.println("{\"success\": false, \"message\": \"Không thể xóa sản phẩm\"}");
            }

        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.println("{\"success\": false, \"message\": \"ID sản phẩm không hợp lệ\"}");
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.println("{\"success\": false, \"message\": \"Có lỗi xảy ra: " + e.getMessage() + "\"}");
        }
    }
}

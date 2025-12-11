package com.pawfood.servlet;

import com.pawfood.model.Product;
import com.pawfood.service.ProductService;
import org.springframework.context.ApplicationContext;
import org.springframework.web.context.support.WebApplicationContextUtils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import java.util.logging.Logger;

/**
 * ProductDetailServlet - Chi tiết sản phẩm
 * URL: /product
 * - Hiển thị chi tiết sản phẩm (?id=1)
 * - Hiển thị sản phẩm liên quan (cùng category)
 */
@WebServlet("/product")
public class ProductDetailServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(ProductDetailServlet.class.getName());

    private ProductService productService;

    @Override
    public void init() throws ServletException {
        super.init();
        ApplicationContext context = WebApplicationContextUtils
                .getWebApplicationContext(getServletContext());
        this.productService = context.getBean(ProductService.class);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Lấy product ID từ parameter
            String idParam = request.getParameter("id");

            if (idParam == null || idParam.isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/products");
                return;
            }

            Integer productId;
            try {
                productId = Integer.parseInt(idParam);
            } catch (NumberFormatException e) {
                LOGGER.warning("Product ID không hợp lệ: " + idParam);
                response.sendRedirect(request.getContextPath() + "/products");
                return;
            }

            // Lấy thông tin product
            Product product = productService.getProductById(productId);

            if (product == null) {
                LOGGER.warning("Không tìm thấy product với ID: " + productId);
                request.setAttribute("error", "Không tìm thấy sản phẩm");
                response.sendRedirect(request.getContextPath() + "/products");
                return;
            }

            // Lấy sản phẩm liên quan (cùng category, loại trừ product hiện tại)
            List<Product> relatedProducts = productService.getProductsByCategory(product.getCategoryId());
            relatedProducts.removeIf(p -> p.getId().equals(productId));

            // Giới hạn số lượng sản phẩm liên quan
            if (relatedProducts.size() > 4) {
                relatedProducts = relatedProducts.subList(0, 4);
            }

            // Set attributes
            request.setAttribute("product", product);
            request.setAttribute("relatedProducts", relatedProducts);
            request.setAttribute("pageTitle", product.getName());

            // Forward to product-detail.jsp
            request.getRequestDispatcher("/WEB-INF/views/product-detail.jsp").forward(request, response);

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi hiển thị chi tiết sản phẩm: " + e.getMessage());
            request.setAttribute("error", "Không thể tải thông tin sản phẩm");
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}

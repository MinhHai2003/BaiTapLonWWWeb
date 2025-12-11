package com.pawfood.servlet;

import com.pawfood.model.Category;
import com.pawfood.model.Product;
import com.pawfood.service.CategoryService;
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
 * HomeServlet - Trang chủ
 * URL: / và /home
 * - Hiển thị sản phẩm nổi bật
 * - Hiển thị danh mục sản phẩm
 * - Sản phẩm mới nhất
 */
@WebServlet(urlPatterns = {"/", "/home"})
public class HomeServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(HomeServlet.class.getName());

    private ProductService productService;
    private CategoryService categoryService;

    @Override
    public void init() throws ServletException {
        super.init();
        ApplicationContext context = WebApplicationContextUtils
                .getWebApplicationContext(getServletContext());
        this.productService = context.getBean(ProductService.class);
        this.categoryService = context.getBean(CategoryService.class);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Lấy danh sách categories
            List<Category> categories = categoryService.getAllCategories();

            // Lấy sản phẩm bán chạy (featured products)
            List<Product> featuredProducts = productService.getBestSellers(8);

            // Lấy sản phẩm mới nhất
            List<Product> latestProducts = productService.getLatestProducts(8);

            // Set attributes
            request.setAttribute("categories", categories);
            request.setAttribute("featuredProducts", featuredProducts);
            request.setAttribute("latestProducts", latestProducts);
            request.setAttribute("pageTitle", "Trang chủ");

            // Forward to home.jsp
            request.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(request, response);

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi hiển thị trang chủ: " + e.getMessage());
            request.setAttribute("error", "Không thể tải trang chủ");
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}

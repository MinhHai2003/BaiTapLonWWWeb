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
 * ProductListServlet - Danh sách sản phẩm
 * URL: /products
 * - Hiển thị danh sách sản phẩm
 * - Filter theo category (?categoryId=1)
 * - Search (?keyword=...)
 * - Pagination support
 */
@WebServlet("/products")
public class ProductListServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(ProductListServlet.class.getName());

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
            // Lấy parameters
            String categoryIdParam = request.getParameter("categoryId");
            String keyword = request.getParameter("keyword");

            List<Product> products;

            // Filter theo category
            if (categoryIdParam != null && !categoryIdParam.isEmpty()) {
                try {
                    Integer categoryId = Integer.parseInt(categoryIdParam);
                    products = productService.getProductsByCategory(categoryId);

                    // Lấy thông tin category để hiển thị
                    Category selectedCategory = categoryService.getCategoryById(categoryId);
                    request.setAttribute("selectedCategory", selectedCategory);
                } catch (NumberFormatException e) {
                    LOGGER.warning("Category ID không hợp lệ: " + categoryIdParam);
                    products = productService.getActiveProducts();
                }
            }
            // Search
            else if (keyword != null && !keyword.trim().isEmpty()) {
                products = productService.searchProducts(keyword.trim());
                request.setAttribute("keyword", keyword.trim());
            }
            // Hiển thị tất cả
            else {
                products = productService.getActiveProducts();
            }

            // Lấy danh sách categories cho filter
            List<Category> categories = categoryService.getAllCategories();

            // Set attributes
            request.setAttribute("products", products);
            request.setAttribute("categories", categories);
            request.setAttribute("pageTitle", "Sản phẩm");

            // Forward to products-list.jsp
            request.getRequestDispatcher("/WEB-INF/views/products-list.jsp").forward(request, response);

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi hiển thị danh sách sản phẩm: " + e.getMessage());
            request.setAttribute("error", "Không thể tải danh sách sản phẩm");
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}

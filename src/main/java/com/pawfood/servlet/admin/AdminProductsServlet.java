package com.pawfood.servlet.admin;

import com.pawfood.model.Product;
import com.pawfood.model.Category;
import com.pawfood.service.ProductService;
import com.pawfood.service.CategoryService;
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
 * AdminProductsServlet - Quản lý danh sách sản phẩm
 * GET: Danh sách sản phẩm với search và filter by category
 */
@WebServlet("/admin/products")
public class AdminProductsServlet extends HttpServlet {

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
            String search = request.getParameter("search");
            String categoryIdParam = request.getParameter("categoryId");

            List<Product> products;

            if (search != null && !search.trim().isEmpty()) {
                // Search products
                products = productService.searchProducts(search.trim());
            } else if (categoryIdParam != null && !categoryIdParam.trim().isEmpty()) {
                // Filter by category
                Integer categoryId = Integer.parseInt(categoryIdParam);
                products = productService.getProductsByCategory(categoryId);
            } else {
                // Get all products (admin view)
                products = productService.getAllProducts();
            }

            // Get all categories for filter dropdown
            List<Category> categories = categoryService.getAllCategoriesIncludingInactive();

            // Set attributes
            request.setAttribute("products", products);
            request.setAttribute("categories", categories);
            request.setAttribute("search", search);
            request.setAttribute("selectedCategoryId", categoryIdParam);

            // Forward to JSP
            request.getRequestDispatcher("/WEB-INF/views/admin/products-list.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Không thể tải danh sách sản phẩm: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
        }
    }
}

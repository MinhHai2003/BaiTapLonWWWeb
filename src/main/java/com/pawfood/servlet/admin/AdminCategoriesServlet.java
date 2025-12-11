package com.pawfood.servlet.admin;

import com.pawfood.model.Category;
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
 * AdminCategoriesServlet - Quản lý danh sách loại sản phẩm
 * GET: Danh sách categories với search
 */
@WebServlet("/admin/categories")
public class AdminCategoriesServlet extends HttpServlet {

    private CategoryService categoryService;

    @Override
    public void init() throws ServletException {
        super.init();
        ApplicationContext context = WebApplicationContextUtils
                .getWebApplicationContext(getServletContext());
        this.categoryService = context.getBean(CategoryService.class);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String search = request.getParameter("search");

            List<Category> categories;

            if (search != null && !search.trim().isEmpty()) {
                // Search categories
                categories = categoryService.searchCategories(search.trim());
            } else {
                // Get all categories (including inactive for admin)
                categories = categoryService.getAllCategoriesIncludingInactive();
            }

            // Add product count for each category
            for (Category category : categories) {
                int productCount = categoryService.countProductsInCategory(category.getId());
                category.setProductCount(productCount);
            }

            // Set attributes
            request.setAttribute("categories", categories);
            request.setAttribute("search", search);

            // Forward to JSP
            request.getRequestDispatcher("/WEB-INF/views/admin/categories-list.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Không thể tải danh sách loại sản phẩm: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
        }
    }
}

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

/**
 * AdminCategoryFormServlet - Form thêm/sửa loại sản phẩm
 * GET: Hiển thị form
 * POST: Save/Update category
 */
@WebServlet("/admin/category/edit")
public class AdminCategoryFormServlet extends HttpServlet {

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
            String idParam = request.getParameter("id");
            Category category = null;

            if (idParam != null && !idParam.trim().isEmpty()) {
                // Edit mode
                Integer id = Integer.parseInt(idParam);
                category = categoryService.getCategoryById(id);

                if (category == null) {
                    request.setAttribute("error", "Không tìm thấy loại sản phẩm với ID: " + id);
                }
            }

            request.setAttribute("category", category);
            request.setAttribute("isEdit", category != null);

            // Forward to JSP
            request.getRequestDispatcher("/WEB-INF/views/admin/category-form.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Không thể tải form loại sản phẩm: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        try {
            // Get form data
            String idParam = request.getParameter("id");
            String name = request.getParameter("name");
            String description = request.getParameter("description");
            String activeParam = request.getParameter("active");

            // Validate
            if (name == null || name.trim().isEmpty()) {
                throw new IllegalArgumentException("Tên loại sản phẩm không được để trống");
            }

            if (name.length() > 255) {
                throw new IllegalArgumentException("Tên loại sản phẩm không được vượt quá 255 ký tự");
            }

            boolean active = "on".equals(activeParam) || "true".equals(activeParam);

            // Create/Update category
            Category category;
            boolean isEdit = (idParam != null && !idParam.trim().isEmpty());

            if (isEdit) {
                // Update existing category
                Integer id = Integer.parseInt(idParam);
                category = categoryService.getCategoryById(id);

                if (category == null) {
                    throw new IllegalArgumentException("Không tìm thấy loại sản phẩm với ID: " + id);
                }

                category.setName(name);
                category.setDescription(description);
                category.setActive(active);

                boolean success = categoryService.updateCategory(category);

                if (success) {
                    response.sendRedirect(request.getContextPath() + "/admin/categories?success=update");
                } else {
                    throw new Exception("Không thể cập nhật loại sản phẩm. Có thể tên đã tồn tại.");
                }

            } else {
                // Create new category
                category = new Category();
                category.setName(name);
                category.setDescription(description);
                category.setActive(active);

                Integer categoryId = categoryService.createCategory(category);

                if (categoryId != null) {
                    response.sendRedirect(request.getContextPath() + "/admin/categories?success=create");
                } else {
                    throw new Exception("Không thể tạo loại sản phẩm mới. Có thể tên đã tồn tại.");
                }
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

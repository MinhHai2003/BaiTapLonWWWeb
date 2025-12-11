package com.pawfood.servlet.admin;

import com.pawfood.service.CategoryService;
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
 * AdminCategoryDeleteServlet - Xóa loại sản phẩm
 * POST: Xóa category (kiểm tra constraint - không có products)
 * Response: JSON
 */
@WebServlet("/admin/category/delete")
public class AdminCategoryDeleteServlet extends HttpServlet {

    private CategoryService categoryService;

    @Override
    public void init() throws ServletException {
        super.init();
        ApplicationContext context = WebApplicationContextUtils
                .getWebApplicationContext(getServletContext());
        this.categoryService = context.getBean(CategoryService.class);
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
                out.println("{\"success\": false, \"message\": \"ID loại sản phẩm không hợp lệ\"}");
                return;
            }

            Integer categoryId = Integer.parseInt(idParam);

            // Kiểm tra constraint: Category còn có products không?
            int productCount = categoryService.countProductsInCategory(categoryId);

            if (productCount > 0) {
                response.setStatus(HttpServletResponse.SC_CONFLICT);
                out.println("{\"success\": false, \"message\": \"Không thể xóa loại sản phẩm còn " + productCount + " sản phẩm\"}");
                return;
            }

            // Xóa category
            boolean deleted = categoryService.deleteCategory(categoryId);

            if (deleted) {
                out.println("{\"success\": true, \"message\": \"Xóa loại sản phẩm thành công\"}");
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                out.println("{\"success\": false, \"message\": \"Không thể xóa loại sản phẩm\"}");
            }

        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            out.println("{\"success\": false, \"message\": \"ID loại sản phẩm không hợp lệ\"}");
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            out.println("{\"success\": false, \"message\": \"Có lỗi xảy ra: " + e.getMessage() + "\"}");
        }
    }
}

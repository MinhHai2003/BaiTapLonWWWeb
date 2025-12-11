package com.pawfood.servlet.admin;

import com.pawfood.model.Product;
import com.pawfood.model.Category;
import com.pawfood.service.ProductService;
import com.pawfood.service.CategoryService;
import org.springframework.context.ApplicationContext;
import org.springframework.web.context.support.WebApplicationContextUtils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.util.List;

/**
 * AdminProductFormServlet - Form thêm/sửa sản phẩm
 * GET: Hiển thị form
 * POST: Save/Update product với upload image
 */
@WebServlet("/admin/product/edit")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
    maxFileSize = 1024 * 1024 * 10,       // 10MB
    maxRequestSize = 1024 * 1024 * 50     // 50MB
)
public class AdminProductFormServlet extends HttpServlet {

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
            String idParam = request.getParameter("id");
            Product product = null;

            if (idParam != null && !idParam.trim().isEmpty()) {
                // Edit mode
                Integer id = Integer.parseInt(idParam);
                product = productService.getProductById(id);

                if (product == null) {
                    request.setAttribute("error", "Không tìm thấy sản phẩm với ID: " + id);
                }
            }

            // Get all categories for dropdown
            List<Category> categories = categoryService.getAllCategories();

            request.setAttribute("product", product);
            request.setAttribute("categories", categories);
            request.setAttribute("isEdit", product != null);

            // Forward to JSP
            request.getRequestDispatcher("/WEB-INF/views/admin/product-form.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Không thể tải form sản phẩm: " + e.getMessage());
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
            String priceParam = request.getParameter("price");
            String stockQuantityParam = request.getParameter("stockQuantity");
            String categoryIdParam = request.getParameter("categoryId");
            String activeParam = request.getParameter("active");

            // Validate
            if (name == null || name.trim().isEmpty()) {
                throw new IllegalArgumentException("Tên sản phẩm không được để trống");
            }

            if (priceParam == null || priceParam.trim().isEmpty()) {
                throw new IllegalArgumentException("Giá sản phẩm không được để trống");
            }

            if (categoryIdParam == null || categoryIdParam.trim().isEmpty()) {
                throw new IllegalArgumentException("Vui lòng chọn loại sản phẩm");
            }

            Double price = Double.parseDouble(priceParam);
            Integer stockQuantity = Integer.parseInt(stockQuantityParam != null ? stockQuantityParam : "0");
            Integer categoryId = Integer.parseInt(categoryIdParam);
            boolean active = "on".equals(activeParam) || "true".equals(activeParam);

            if (price < 0) {
                throw new IllegalArgumentException("Giá sản phẩm phải >= 0");
            }

            if (stockQuantity < 0) {
                throw new IllegalArgumentException("Số lượng tồn kho phải >= 0");
            }

            // Handle image upload
            String imageUrl = null;
            Part filePart = request.getPart("image");

            if (filePart != null && filePart.getSize() > 0) {
                String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
                String fileExtension = fileName.substring(fileName.lastIndexOf("."));
                String newFileName = System.currentTimeMillis() + fileExtension;

                // Upload path
                String uploadPath = getServletContext().getRealPath("") + File.separator + "images" + File.separator + "products";
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }

                String filePath = uploadPath + File.separator + newFileName;
                filePart.write(filePath);

                imageUrl = request.getContextPath() + "/images/products/" + newFileName;
            }

            // Create/Update product
            Product product;
            boolean isEdit = (idParam != null && !idParam.trim().isEmpty());

            if (isEdit) {
                // Update existing product
                Integer id = Integer.parseInt(idParam);
                product = productService.getProductById(id);

                if (product == null) {
                    throw new IllegalArgumentException("Không tìm thấy sản phẩm với ID: " + id);
                }

                product.setName(name);
                product.setDescription(description);
                product.setPrice(price);
                product.setStockQuantity(stockQuantity);
                product.setCategoryId(categoryId);
                product.setActive(active);

                // Only update image if new one is uploaded
                if (imageUrl != null) {
                    product.setImageUrl(imageUrl);
                }

                boolean success = productService.updateProduct(product);

                if (success) {
                    response.sendRedirect(request.getContextPath() + "/admin/products?success=update");
                } else {
                    throw new Exception("Không thể cập nhật sản phẩm");
                }

            } else {
                // Create new product
                product = new Product();
                product.setName(name);
                product.setDescription(description);
                product.setPrice(price);
                product.setStockQuantity(stockQuantity);
                product.setCategoryId(categoryId);
                product.setImageUrl(imageUrl != null ? imageUrl : request.getContextPath() + "/images/products/default.jpg");
                product.setActive(active);

                Integer productId = productService.createProduct(product);

                if (productId != null) {
                    response.sendRedirect(request.getContextPath() + "/admin/products?success=create");
                } else {
                    throw new Exception("Không thể tạo sản phẩm mới");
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

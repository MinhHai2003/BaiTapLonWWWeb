package com.pawfood.service;

import com.pawfood.model.Product;
import com.pawfood.repository.ProductRepository;
import com.pawfood.repository.CategoryRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.logging.Logger;

/**
 * Service xử lý business logic cho Product
 * - CRUD operations
 * - Stock management
 * - Validation
 * - Business rules
 */
@Service
public class ProductService {

    private static final Logger LOGGER = Logger.getLogger(ProductService.class.getName());

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private CategoryRepository categoryRepository;

    /**
     * Lấy danh sách tất cả products (admin view)
     */
    public List<Product> getAllProducts() {
        return productRepository.findAll();
    }

    /**
     * Lấy danh sách products đang active (customer view)
     */
    public List<Product> getActiveProducts() {
        return productRepository.findActive();
    }

    /**
     * Lấy product theo ID
     */
    public Product getProductById(Integer id) {
        if (id == null || id <= 0) {
            LOGGER.warning("Product ID không hợp lệ: " + id);
            return null;
        }
        return productRepository.findById(id);
    }

    /**
     * Lấy products theo category
     */
    public List<Product> getProductsByCategory(Integer categoryId) {
        if (categoryId == null || categoryId <= 0) {
            LOGGER.warning("Category ID không hợp lệ: " + categoryId);
            return List.of();
        }
        return productRepository.findByCategory(categoryId);
    }

    /**
     * Tạo product mới
     */
    public Integer createProduct(Product product) {
        try {
            // Validate
            if (!validateProduct(product)) {
                return null;
            }

            // Kiểm tra category có tồn tại không
            if (categoryRepository.findById(product.getCategoryId()) == null) {
                LOGGER.warning("Không tìm thấy category với ID: " + product.getCategoryId());
                return null;
            }

            // Lưu vào database
            Integer productId = productRepository.save(product);
            if (productId != null) {
                LOGGER.info("Tạo product thành công: " + product.getName());
            }

            return productId;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi tạo product: " + e.getMessage());
            return null;
        }
    }

    /**
     * Cập nhật thông tin product
     */
    public boolean updateProduct(Product product) {
        try {
            // Validate
            if (product.getId() == null || product.getId() <= 0) {
                LOGGER.warning("Product ID không hợp lệ");
                return false;
            }

            if (!validateProduct(product)) {
                return false;
            }

            // Kiểm tra product có tồn tại không
            Product existingProduct = productRepository.findById(product.getId());
            if (existingProduct == null) {
                LOGGER.warning("Không tìm thấy product với ID: " + product.getId());
                return false;
            }

            // Kiểm tra category có tồn tại không
            if (categoryRepository.findById(product.getCategoryId()) == null) {
                LOGGER.warning("Không tìm thấy category với ID: " + product.getCategoryId());
                return false;
            }

            // Cập nhật
            boolean updated = productRepository.update(product);
            if (updated) {
                LOGGER.info("Cập nhật product thành công: " + product.getName());
            }

            return updated;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi cập nhật product: " + e.getMessage());
            return false;
        }
    }

    /**
     * Xóa product
     * Chỉ xóa được nếu product chưa có trong order nào
     */
    public boolean deleteProduct(Integer id) {
        try {
            if (id == null || id <= 0) {
                LOGGER.warning("Product ID không hợp lệ: " + id);
                return false;
            }

            // Kiểm tra product có tồn tại không
            Product product = productRepository.findById(id);
            if (product == null) {
                LOGGER.warning("Không tìm thấy product với ID: " + id);
                return false;
            }

            // Kiểm tra có thể xóa không (không có trong order)
            if (!productRepository.canDelete(id)) {
                LOGGER.warning("Không thể xóa product vì đã có trong đơn hàng");
                return false;
            }

            // Xóa product
            boolean deleted = productRepository.delete(id);
            if (deleted) {
                LOGGER.info("Xóa product thành công: " + product.getName());
            }

            return deleted;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi xóa product: " + e.getMessage());
            return false;
        }
    }

    /**
     * Tìm kiếm products theo keyword
     */
    public List<Product> searchProducts(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return getActiveProducts();
        }
        return productRepository.search(keyword.trim());
    }

    /**
     * Cập nhật stock quantity
     */
    public boolean updateStock(Integer id, int quantity) {
        try {
            if (id == null || id <= 0) {
                LOGGER.warning("Product ID không hợp lệ: " + id);
                return false;
            }

            if (quantity < 0) {
                LOGGER.warning("Số lượng không được âm");
                return false;
            }

            Product product = productRepository.findById(id);
            if (product == null) {
                LOGGER.warning("Không tìm thấy product với ID: " + id);
                return false;
            }

            boolean updated = productRepository.updateStock(id, quantity);
            if (updated) {
                LOGGER.info("Cập nhật stock thành công cho product: " + product.getName());
            }

            return updated;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi cập nhật stock: " + e.getMessage());
            return false;
        }
    }

    /**
     * Kiểm tra sản phẩm có đủ hàng không
     */
    public boolean hasEnoughStock(Integer productId, int requestedQuantity) {
        if (productId == null || productId <= 0 || requestedQuantity <= 0) {
            return false;
        }
        return productRepository.hasEnoughStock(productId, requestedQuantity);
    }

    /**
     * Giảm stock khi có đơn hàng
     */
    public boolean decreaseStock(Integer productId, int quantity) {
        try {
            if (productId == null || productId <= 0 || quantity <= 0) {
                LOGGER.warning("Tham số không hợp lệ");
                return false;
            }

            // Kiểm tra có đủ hàng không
            if (!hasEnoughStock(productId, quantity)) {
                LOGGER.warning("Không đủ hàng cho product ID: " + productId);
                return false;
            }

            boolean decreased = productRepository.decreaseStock(productId, quantity);
            if (decreased) {
                LOGGER.info("Giảm stock thành công cho product ID: " + productId);
            }

            return decreased;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi giảm stock: " + e.getMessage());
            return false;
        }
    }

    /**
     * Tăng stock khi hủy đơn hàng
     */
    public boolean increaseStock(Integer productId, int quantity) {
        try {
            if (productId == null || productId <= 0 || quantity <= 0) {
                LOGGER.warning("Tham số không hợp lệ");
                return false;
            }

            boolean increased = productRepository.increaseStock(productId, quantity);
            if (increased) {
                LOGGER.info("Tăng stock thành công cho product ID: " + productId);
            }

            return increased;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi tăng stock: " + e.getMessage());
            return false;
        }
    }

    /**
     * Lấy sản phẩm bán chạy nhất
     */
    public List<Product> getBestSellers(int limit) {
        if (limit <= 0) {
            limit = 10;
        }
        return productRepository.findBestSellers(limit);
    }

    /**
     * Lấy sản phẩm mới nhất
     */
    public List<Product> getLatestProducts(int limit) {
        if (limit <= 0) {
            limit = 10;
        }
        return productRepository.findLatest(limit);
    }

    /**
     * Vô hiệu hóa product (soft delete)
     */
    public boolean deactivateProduct(Integer id) {
        try {
            if (id == null || id <= 0) {
                LOGGER.warning("Product ID không hợp lệ: " + id);
                return false;
            }

            Product product = productRepository.findById(id);
            if (product == null) {
                LOGGER.warning("Không tìm thấy product với ID: " + id);
                return false;
            }

            boolean deactivated = productRepository.deactivate(id);
            if (deactivated) {
                LOGGER.info("Vô hiệu hóa product thành công: " + product.getName());
            }

            return deactivated;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi vô hiệu hóa product: " + e.getMessage());
            return false;
        }
    }

    /**
     * Kích hoạt lại product
     */
    public boolean activateProduct(Integer id) {
        try {
            if (id == null || id <= 0) {
                LOGGER.warning("Product ID không hợp lệ: " + id);
                return false;
            }

            boolean activated = productRepository.activate(id);
            if (activated) {
                LOGGER.info("Kích hoạt product thành công với ID: " + id);
            }

            return activated;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi kích hoạt product: " + e.getMessage());
            return false;
        }
    }

    /**
     * Validate thông tin product
     */
    private boolean validateProduct(Product product) {
        if (product == null) {
            LOGGER.warning("Product không được null");
            return false;
        }

        if (product.getName() == null || product.getName().trim().isEmpty()) {
            LOGGER.warning("Tên product không được để trống");
            return false;
        }

        if (product.getName().length() > 255) {
            LOGGER.warning("Tên product không được quá 255 ký tự");
            return false;
        }

        if (product.getPrice() == null || product.getPrice() < 0) {
            LOGGER.warning("Giá không hợp lệ");
            return false;
        }

        if (product.getStockQuantity() == null || product.getStockQuantity() < 0) {
            LOGGER.warning("Số lượng tồn kho không hợp lệ");
            return false;
        }

        if (product.getCategoryId() == null || product.getCategoryId() <= 0) {
            LOGGER.warning("Category ID không hợp lệ");
            return false;
        }

        return true;
    }

    /**
     * Đếm tổng số products
     */
    public int countAllProducts() {
        return productRepository.countAll();
    }

    /**
     * Đếm số products trong category
     */
    public int countProductsByCategory(Integer categoryId) {
        if (categoryId == null || categoryId <= 0) {
            return 0;
        }
        return productRepository.countByCategory(categoryId);
    }
}

package com.pawfood.service;

import com.pawfood.model.Category;
import com.pawfood.repository.CategoryRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.logging.Logger;

/**
 * Service xử lý business logic cho Category
 * - CRUD operations
 * - Validation
 * - Business rules
 */
@Service
public class CategoryService {

    private static final Logger LOGGER = Logger.getLogger(CategoryService.class.getName());

    @Autowired
    private CategoryRepository categoryRepository;

    /**
     * Lấy danh sách tất cả categories (chỉ active)
     */
    public List<Category> getAllCategories() {
        return categoryRepository.findAll();
    }

    /**
     * Lấy danh sách tất cả categories bao gồm cả inactive (cho admin)
     */
    public List<Category> getAllCategoriesIncludingInactive() {
        return categoryRepository.findAllIncludingInactive();
    }

    /**
     * Lấy category theo ID
     */
    public Category getCategoryById(Integer id) {
        if (id == null || id <= 0) {
            LOGGER.warning("Category ID không hợp lệ: " + id);
            return null;
        }
        return categoryRepository.findById(id);
    }

    /**
     * Tạo category mới
     */
    public Integer createCategory(Category category) {
        try {
            // Validate
            if (!validateCategory(category)) {
                return null;
            }

            // Kiểm tra tên category đã tồn tại chưa
            if (categoryRepository.existsByName(category.getName())) {
                LOGGER.warning("Tên category đã tồn tại: " + category.getName());
                return null;
            }

            // Lưu vào database
            Integer categoryId = categoryRepository.save(category);
            if (categoryId != null) {
                LOGGER.info("Tạo category thành công: " + category.getName());
            }

            return categoryId;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi tạo category: " + e.getMessage());
            return null;
        }
    }

    /**
     * Cập nhật thông tin category
     */
    public boolean updateCategory(Category category) {
        try {
            // Validate
            if (category.getId() == null || category.getId() <= 0) {
                LOGGER.warning("Category ID không hợp lệ");
                return false;
            }

            if (!validateCategory(category)) {
                return false;
            }

            // Kiểm tra category có tồn tại không
            Category existingCategory = categoryRepository.findById(category.getId());
            if (existingCategory == null) {
                LOGGER.warning("Không tìm thấy category với ID: " + category.getId());
                return false;
            }

            // Kiểm tra tên category đã tồn tại chưa (trừ chính nó)
            if (categoryRepository.existsByNameExcludingId(category.getName(), category.getId())) {
                LOGGER.warning("Tên category đã tồn tại: " + category.getName());
                return false;
            }

            // Cập nhật
            boolean updated = categoryRepository.update(category);
            if (updated) {
                LOGGER.info("Cập nhật category thành công: " + category.getName());
            }

            return updated;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi cập nhật category: " + e.getMessage());
            return false;
        }
    }

    /**
     * Xóa category
     * Chỉ xóa được nếu category chưa có products nào
     */
    public boolean deleteCategory(Integer id) {
        try {
            if (id == null || id <= 0) {
                LOGGER.warning("Category ID không hợp lệ: " + id);
                return false;
            }

            // Kiểm tra category có tồn tại không
            Category category = categoryRepository.findById(id);
            if (category == null) {
                LOGGER.warning("Không tìm thấy category với ID: " + id);
                return false;
            }

            // Kiểm tra có thể xóa không (không có products)
            if (!categoryRepository.canDelete(id)) {
                int productCount = categoryRepository.countProductsInCategory(id);
                LOGGER.warning("Không thể xóa category vì còn " + productCount + " sản phẩm");
                return false;
            }

            // Xóa category
            boolean deleted = categoryRepository.delete(id);
            if (deleted) {
                LOGGER.info("Xóa category thành công: " + category.getName());
            }

            return deleted;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi xóa category: " + e.getMessage());
            return false;
        }
    }

    /**
     * Tìm kiếm categories theo keyword
     */
    public List<Category> searchCategories(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return getAllCategories();
        }
        return categoryRepository.search(keyword.trim());
    }

    /**
     * Đếm số products trong category
     */
    public int countProductsInCategory(Integer categoryId) {
        if (categoryId == null || categoryId <= 0) {
            return 0;
        }
        return categoryRepository.countProductsInCategory(categoryId);
    }

    /**
     * Vô hiệu hóa category (soft delete)
     */
    public boolean deactivateCategory(Integer id) {
        try {
            if (id == null || id <= 0) {
                LOGGER.warning("Category ID không hợp lệ: " + id);
                return false;
            }

            Category category = categoryRepository.findById(id);
            if (category == null) {
                LOGGER.warning("Không tìm thấy category với ID: " + id);
                return false;
            }

            boolean deactivated = categoryRepository.deactivate(id);
            if (deactivated) {
                LOGGER.info("Vô hiệu hóa category thành công: " + category.getName());
            }

            return deactivated;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi vô hiệu hóa category: " + e.getMessage());
            return false;
        }
    }

    /**
     * Kích hoạt lại category
     */
    public boolean activateCategory(Integer id) {
        try {
            if (id == null || id <= 0) {
                LOGGER.warning("Category ID không hợp lệ: " + id);
                return false;
            }

            boolean activated = categoryRepository.activate(id);
            if (activated) {
                LOGGER.info("Kích hoạt category thành công với ID: " + id);
            }

            return activated;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi kích hoạt category: " + e.getMessage());
            return false;
        }
    }

    /**
     * Validate thông tin category
     */
    private boolean validateCategory(Category category) {
        if (category == null) {
            LOGGER.warning("Category không được null");
            return false;
        }

        if (category.getName() == null || category.getName().trim().isEmpty()) {
            LOGGER.warning("Tên category không được để trống");
            return false;
        }

        if (category.getName().length() > 255) {
            LOGGER.warning("Tên category không được quá 255 ký tự");
            return false;
        }

        return true;
    }

    /**
     * Đếm tổng số categories
     */
    public int countAllCategories() {
        return categoryRepository.countAll();
    }
}

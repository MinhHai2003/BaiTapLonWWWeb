package com.pawfood.repository;

import com.pawfood.model.Category;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.support.GeneratedKeyHolder;
import org.springframework.jdbc.support.KeyHolder;
import org.springframework.stereotype.Repository;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.List;

@Repository
public class CategoryRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private static final RowMapper<Category> CATEGORY_ROW_MAPPER = new RowMapper<Category>() {
        @Override
        public Category mapRow(ResultSet rs, int rowNum) throws SQLException {
            Category category = new Category();
            category.setId(rs.getInt("category_id"));
            category.setName(rs.getString("category_name"));
            category.setDescription(rs.getString("description"));
            category.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
            category.setUpdatedAt(rs.getTimestamp("updated_at").toLocalDateTime());
            return category;
        }
    };

    /**
     * Tìm category theo ID
     */
    public Category findById(Integer id) {
        String sql = "SELECT * FROM categories WHERE category_id = ?";
        try {
            return jdbcTemplate.queryForObject(sql, CATEGORY_ROW_MAPPER, id);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    /**
     * Lấy danh sách tất cả categories
     */
    public List<Category> findAll() {
        String sql = "SELECT * FROM categories WHERE is_active = TRUE ORDER BY category_name ASC";
        return jdbcTemplate.query(sql, CATEGORY_ROW_MAPPER);
    }

    /**
     * Lấy tất cả categories kể cả inactive
     */
    public List<Category> findAllIncludingInactive() {
        String sql = "SELECT * FROM categories ORDER BY category_name ASC";
        return jdbcTemplate.query(sql, CATEGORY_ROW_MAPPER);
    }

    /**
     * Lưu category mới
     * @return categoryId của category vừa tạo
     */
    public Integer save(Category category) {
        String sql = "INSERT INTO categories (category_name, description, is_active) " +
                     "VALUES (?, ?, TRUE)";

        KeyHolder keyHolder = new GeneratedKeyHolder();

        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, category.getName());
            ps.setString(2, category.getDescription());
            return ps;
        }, keyHolder);

        return keyHolder.getKey().intValue();
    }

    /**
     * Cập nhật thông tin category
     */
    public boolean update(Category category) {
        String sql = "UPDATE categories SET category_name = ?, description = ? " +
                     "WHERE category_id = ?";

        int rowsAffected = jdbcTemplate.update(sql,
                category.getName(),
                category.getDescription(),
                category.getId()
        );

        return rowsAffected > 0;
    }

    /**
     * Xóa category
     */
    public boolean delete(Integer id) {
        String sql = "DELETE FROM categories WHERE category_id = ?";
        int rowsAffected = jdbcTemplate.update(sql, id);
        return rowsAffected > 0;
    }

    /**
     * Kiểm tra xem có thể xóa category không (category chưa có products nào)
     */
    public boolean canDelete(Integer id) {
        String sql = "SELECT COUNT(*) FROM products WHERE category_id = ?";
        Integer productCount = jdbcTemplate.queryForObject(sql, Integer.class, id);
        return productCount == 0;
    }

    /**
     * Tìm kiếm categories theo keyword (tên, mô tả)
     */
    public List<Category> search(String keyword) {
        String sql = "SELECT * FROM categories WHERE " +
                     "(category_name LIKE ? OR description LIKE ?) AND is_active = TRUE " +
                     "ORDER BY category_name ASC";
        String searchPattern = "%" + keyword + "%";
        return jdbcTemplate.query(sql, CATEGORY_ROW_MAPPER, searchPattern, searchPattern);
    }

    /**
     * Kiểm tra tên category đã tồn tại chưa
     */
    public boolean existsByName(String name) {
        String sql = "SELECT COUNT(*) FROM categories WHERE category_name = ?";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, name);
        return count > 0;
    }

    /**
     * Kiểm tra tên category đã tồn tại chưa (trừ category hiện tại khi update)
     */
    public boolean existsByNameExcludingId(String name, Integer excludeId) {
        String sql = "SELECT COUNT(*) FROM categories WHERE category_name = ? AND category_id != ?";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, name, excludeId);
        return count > 0;
    }

    /**
     * Đếm tổng số categories
     */
    public int countAll() {
        String sql = "SELECT COUNT(*) FROM categories WHERE is_active = TRUE";
        return jdbcTemplate.queryForObject(sql, Integer.class);
    }

    /**
     * Đếm số products trong category
     */
    public int countProductsInCategory(Integer categoryId) {
        String sql = "SELECT COUNT(*) FROM products WHERE category_id = ? AND is_active = TRUE";
        return jdbcTemplate.queryForObject(sql, Integer.class, categoryId);
    }

    /**
     * Vô hiệu hóa category (soft delete)
     */
    public boolean deactivate(Integer id) {
        String sql = "UPDATE categories SET is_active = FALSE WHERE category_id = ?";
        int rowsAffected = jdbcTemplate.update(sql, id);
        return rowsAffected > 0;
    }

    /**
     * Kích hoạt lại category
     */
    public boolean activate(Integer id) {
        String sql = "UPDATE categories SET is_active = TRUE WHERE category_id = ?";
        int rowsAffected = jdbcTemplate.update(sql, id);
        return rowsAffected > 0;
    }
}

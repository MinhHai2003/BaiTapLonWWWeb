package com.pawfood.repository;

import com.pawfood.model.Product;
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
public class ProductRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private static final RowMapper<Product> PRODUCT_ROW_MAPPER = new RowMapper<Product>() {
        @Override
        public Product mapRow(ResultSet rs, int rowNum) throws SQLException {
            Product product = new Product();
            product.setId(rs.getInt("product_id"));
            product.setName(rs.getString("product_name"));
            product.setDescription(rs.getString("description"));
            product.setPrice(rs.getDouble("price"));
            product.setStockQuantity(rs.getInt("stock_quantity"));
            product.setImageUrl(rs.getString("image_url"));
            product.setCategoryId(rs.getInt("category_id"));

            // Lấy category name nếu có join
            try {
                product.setCategoryName(rs.getString("category_name"));
            } catch (SQLException e) {
                // Column không tồn tại, bỏ qua
            }

            product.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
            product.setUpdatedAt(rs.getTimestamp("updated_at").toLocalDateTime());
            return product;
        }
    };

    /**
     * Tìm product theo ID
     */
    public Product findById(Integer id) {
        String sql = "SELECT p.*, c.category_name " +
                     "FROM products p " +
                     "LEFT JOIN categories c ON p.category_id = c.category_id " +
                     "WHERE p.product_id = ?";
        try {
            return jdbcTemplate.queryForObject(sql, PRODUCT_ROW_MAPPER, id);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    /**
     * Lấy danh sách tất cả products
     */
    public List<Product> findAll() {
        String sql = "SELECT p.*, c.category_name " +
                     "FROM products p " +
                     "LEFT JOIN categories c ON p.category_id = c.category_id " +
                     "WHERE p.is_active = TRUE " +
                     "ORDER BY p.created_at DESC";
        return jdbcTemplate.query(sql, PRODUCT_ROW_MAPPER);
    }

    /**
     * Lấy danh sách products theo category
     */
    public List<Product> findByCategory(Integer categoryId) {
        String sql = "SELECT p.*, c.category_name " +
                     "FROM products p " +
                     "LEFT JOIN categories c ON p.category_id = c.category_id " +
                     "WHERE p.category_id = ? AND p.is_active = TRUE " +
                     "ORDER BY p.created_at DESC";
        return jdbcTemplate.query(sql, PRODUCT_ROW_MAPPER, categoryId);
    }

    /**
     * Lấy danh sách products đang active (hiển thị cho khách)
     */
    public List<Product> findActive() {
        String sql = "SELECT p.*, c.category_name " +
                     "FROM products p " +
                     "LEFT JOIN categories c ON p.category_id = c.category_id " +
                     "WHERE p.is_active = TRUE AND c.is_active = TRUE " +
                     "ORDER BY p.created_at DESC";
        return jdbcTemplate.query(sql, PRODUCT_ROW_MAPPER);
    }

    /**
     * Lưu product mới
     * @return productId của product vừa tạo
     */
    public Integer save(Product product) {
        String sql = "INSERT INTO products (category_id, product_name, description, price, " +
                     "stock_quantity, image_url, weight, brand, origin, is_active) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, TRUE)";

        KeyHolder keyHolder = new GeneratedKeyHolder();

        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, product.getCategoryId());
            ps.setString(2, product.getName());
            ps.setString(3, product.getDescription());
            ps.setDouble(4, product.getPrice());
            ps.setInt(5, product.getStockQuantity());
            ps.setString(6, product.getImageUrl());
            ps.setString(7, null); // weight - sẽ update sau nếu cần
            ps.setString(8, null); // brand - sẽ update sau nếu cần
            ps.setString(9, null); // origin - sẽ update sau nếu cần
            return ps;
        }, keyHolder);

        return keyHolder.getKey().intValue();
    }

    /**
     * Cập nhật thông tin product
     */
    public boolean update(Product product) {
        String sql = "UPDATE products SET category_id = ?, product_name = ?, description = ?, " +
                     "price = ?, stock_quantity = ?, image_url = ? " +
                     "WHERE product_id = ?";

        int rowsAffected = jdbcTemplate.update(sql,
                product.getCategoryId(),
                product.getName(),
                product.getDescription(),
                product.getPrice(),
                product.getStockQuantity(),
                product.getImageUrl(),
                product.getId()
        );

        return rowsAffected > 0;
    }

    /**
     * Xóa product
     */
    public boolean delete(Integer id) {
        String sql = "DELETE FROM products WHERE product_id = ?";
        int rowsAffected = jdbcTemplate.update(sql, id);
        return rowsAffected > 0;
    }

    /**
     * Kiểm tra xem có thể xóa product không (product chưa có trong order nào)
     */
    public boolean canDelete(Integer id) {
        String sql = "SELECT COUNT(*) FROM order_details WHERE product_id = ?";
        Integer orderCount = jdbcTemplate.queryForObject(sql, Integer.class, id);
        return orderCount == 0;
    }

    /**
     * Tìm kiếm products theo keyword (tên, mô tả)
     */
    public List<Product> search(String keyword) {
        String sql = "SELECT p.*, c.category_name " +
                     "FROM products p " +
                     "LEFT JOIN categories c ON p.category_id = c.category_id " +
                     "WHERE (p.product_name LIKE ? OR p.description LIKE ? OR c.category_name LIKE ?) " +
                     "AND p.is_active = TRUE " +
                     "ORDER BY p.created_at DESC";
        String searchPattern = "%" + keyword + "%";
        return jdbcTemplate.query(sql, PRODUCT_ROW_MAPPER, searchPattern, searchPattern, searchPattern);
    }

    /**
     * Cập nhật số lượng tồn kho
     */
    public boolean updateStock(Integer id, int quantity) {
        String sql = "UPDATE products SET stock_quantity = ? WHERE product_id = ?";
        int rowsAffected = jdbcTemplate.update(sql, quantity, id);
        return rowsAffected > 0;
    }

    /**
     * Giảm số lượng tồn kho (khi có đơn hàng)
     */
    public boolean decreaseStock(Integer id, int quantity) {
        String sql = "UPDATE products SET stock_quantity = stock_quantity - ? " +
                     "WHERE product_id = ? AND stock_quantity >= ?";
        int rowsAffected = jdbcTemplate.update(sql, quantity, id, quantity);
        return rowsAffected > 0;
    }

    /**
     * Tăng số lượng tồn kho (khi hủy đơn hàng)
     */
    public boolean increaseStock(Integer id, int quantity) {
        String sql = "UPDATE products SET stock_quantity = stock_quantity + ? WHERE product_id = ?";
        int rowsAffected = jdbcTemplate.update(sql, quantity, id);
        return rowsAffected > 0;
    }

    /**
     * Kiểm tra sản phẩm có đủ hàng không
     */
    public boolean hasEnoughStock(Integer productId, int requestedQuantity) {
        String sql = "SELECT stock_quantity FROM products WHERE product_id = ? AND is_active = TRUE";
        try {
            Integer stockQuantity = jdbcTemplate.queryForObject(sql, Integer.class, productId);
            return stockQuantity >= requestedQuantity;
        } catch (EmptyResultDataAccessException e) {
            return false;
        }
    }

    /**
     * Lấy số lượng tồn kho
     */
    public Integer getStockQuantity(Integer productId) {
        String sql = "SELECT stock_quantity FROM products WHERE product_id = ?";
        try {
            return jdbcTemplate.queryForObject(sql, Integer.class, productId);
        } catch (EmptyResultDataAccessException e) {
            return 0;
        }
    }

    /**
     * Đếm tổng số products
     */
    public int countAll() {
        String sql = "SELECT COUNT(*) FROM products WHERE is_active = TRUE";
        return jdbcTemplate.queryForObject(sql, Integer.class);
    }

    /**
     * Đếm số products trong category
     */
    public int countByCategory(Integer categoryId) {
        String sql = "SELECT COUNT(*) FROM products WHERE category_id = ? AND is_active = TRUE";
        return jdbcTemplate.queryForObject(sql, Integer.class, categoryId);
    }

    /**
     * Lấy sản phẩm bán chạy nhất
     */
    public List<Product> findBestSellers(int limit) {
        String sql = "SELECT p.*, c.category_name, COALESCE(SUM(od.quantity), 0) as total_sold " +
                     "FROM products p " +
                     "LEFT JOIN categories c ON p.category_id = c.category_id " +
                     "LEFT JOIN order_details od ON p.product_id = od.product_id " +
                     "WHERE p.is_active = TRUE AND c.is_active = TRUE " +
                     "GROUP BY p.product_id " +
                     "ORDER BY total_sold DESC " +
                     "LIMIT ?";
        return jdbcTemplate.query(sql, PRODUCT_ROW_MAPPER, limit);
    }

    /**
     * Lấy sản phẩm mới nhất
     */
    public List<Product> findLatest(int limit) {
        String sql = "SELECT p.*, c.category_name " +
                     "FROM products p " +
                     "LEFT JOIN categories c ON p.category_id = c.category_id " +
                     "WHERE p.is_active = TRUE AND c.is_active = TRUE " +
                     "ORDER BY p.created_at DESC " +
                     "LIMIT ?";
        return jdbcTemplate.query(sql, PRODUCT_ROW_MAPPER, limit);
    }

    /**
     * Vô hiệu hóa product (soft delete)
     */
    public boolean deactivate(Integer id) {
        String sql = "UPDATE products SET is_active = FALSE WHERE product_id = ?";
        int rowsAffected = jdbcTemplate.update(sql, id);
        return rowsAffected > 0;
    }

    /**
     * Kích hoạt lại product
     */
    public boolean activate(Integer id) {
        String sql = "UPDATE products SET is_active = TRUE WHERE product_id = ?";
        int rowsAffected = jdbcTemplate.update(sql, id);
        return rowsAffected > 0;
    }
}

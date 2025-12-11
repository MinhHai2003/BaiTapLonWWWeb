package com.pawfood.repository;

import com.pawfood.model.OrderItem;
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
public class OrderItemRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private static final RowMapper<OrderItem> ORDER_ITEM_ROW_MAPPER = new RowMapper<OrderItem>() {
        @Override
        public OrderItem mapRow(ResultSet rs, int rowNum) throws SQLException {
            OrderItem orderItem = new OrderItem();
            orderItem.setId(rs.getInt("order_detail_id"));
            orderItem.setOrderId(rs.getInt("order_id"));
            orderItem.setProductId(rs.getInt("product_id"));

            // Lấy product name nếu có join
            try {
                orderItem.setProductName(rs.getString("product_name"));
            } catch (SQLException e) {
                // Column không tồn tại, bỏ qua
            }

            orderItem.setPrice(rs.getDouble("unit_price"));
            orderItem.setQuantity(rs.getInt("quantity"));
            orderItem.setSubtotal(rs.getDouble("subtotal"));

            return orderItem;
        }
    };

    /**
     * Tìm order item theo ID
     */
    public OrderItem findById(Integer id) {
        String sql = "SELECT od.*, p.product_name " +
                     "FROM order_details od " +
                     "LEFT JOIN products p ON od.product_id = p.product_id " +
                     "WHERE od.order_detail_id = ?";
        try {
            return jdbcTemplate.queryForObject(sql, ORDER_ITEM_ROW_MAPPER, id);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    /**
     * Lấy danh sách order items theo orderId
     */
    public List<OrderItem> findByOrderId(Integer orderId) {
        String sql = "SELECT od.*, p.product_name " +
                     "FROM order_details od " +
                     "LEFT JOIN products p ON od.product_id = p.product_id " +
                     "WHERE od.order_id = ? " +
                     "ORDER BY od.order_detail_id ASC";
        return jdbcTemplate.query(sql, ORDER_ITEM_ROW_MAPPER, orderId);
    }

    /**
     * Lưu order item mới
     * @return orderItemId của order item vừa tạo
     */
    public Integer save(OrderItem orderItem) {
        String sql = "INSERT INTO order_details (order_id, product_id, quantity, unit_price, subtotal) " +
                     "VALUES (?, ?, ?, ?, ?)";

        KeyHolder keyHolder = new GeneratedKeyHolder();

        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, orderItem.getOrderId());
            ps.setInt(2, orderItem.getProductId());
            ps.setInt(3, orderItem.getQuantity());
            ps.setDouble(4, orderItem.getPrice());
            ps.setDouble(5, orderItem.getSubtotal());
            return ps;
        }, keyHolder);

        return keyHolder.getKey().intValue();
    }

    /**
     * Cập nhật thông tin order item (chủ yếu là quantity)
     */
    public boolean update(OrderItem orderItem) {
        String sql = "UPDATE order_details SET quantity = ?, unit_price = ?, subtotal = ? " +
                     "WHERE order_detail_id = ?";

        int rowsAffected = jdbcTemplate.update(sql,
                orderItem.getQuantity(),
                orderItem.getPrice(),
                orderItem.getSubtotal(),
                orderItem.getId()
        );

        return rowsAffected > 0;
    }

    /**
     * Cập nhật quantity của order item
     */
    public boolean updateQuantity(Integer orderItemId, int newQuantity) {
        // Lấy thông tin order item hiện tại
        OrderItem orderItem = findById(orderItemId);
        if (orderItem == null) {
            return false;
        }

        // Tính lại subtotal
        double newSubtotal = orderItem.getPrice() * newQuantity;

        String sql = "UPDATE order_details SET quantity = ?, subtotal = ? " +
                     "WHERE order_detail_id = ?";

        int rowsAffected = jdbcTemplate.update(sql, newQuantity, newSubtotal, orderItemId);
        return rowsAffected > 0;
    }

    /**
     * Xóa order item
     */
    public boolean delete(Integer id) {
        String sql = "DELETE FROM order_details WHERE order_detail_id = ?";
        int rowsAffected = jdbcTemplate.update(sql, id);
        return rowsAffected > 0;
    }

    /**
     * Xóa tất cả order items của một order
     */
    public boolean deleteByOrderId(Integer orderId) {
        String sql = "DELETE FROM order_details WHERE order_id = ?";
        int rowsAffected = jdbcTemplate.update(sql, orderId);
        return rowsAffected > 0;
    }

    /**
     * Đếm số lượng items trong order
     */
    public int countByOrderId(Integer orderId) {
        String sql = "SELECT COUNT(*) FROM order_details WHERE order_id = ?";
        return jdbcTemplate.queryForObject(sql, Integer.class, orderId);
    }

    /**
     * Tính tổng subtotal của tất cả items trong order
     */
    public Double calculateTotalByOrderId(Integer orderId) {
        String sql = "SELECT COALESCE(SUM(subtotal), 0) FROM order_details WHERE order_id = ?";
        return jdbcTemplate.queryForObject(sql, Double.class, orderId);
    }

    /**
     * Kiểm tra xem product có trong order item nào không
     */
    public boolean existsByProductId(Integer productId) {
        String sql = "SELECT COUNT(*) FROM order_details WHERE product_id = ?";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, productId);
        return count > 0;
    }

    /**
     * Lấy order item theo order_id và product_id
     */
    public OrderItem findByOrderIdAndProductId(Integer orderId, Integer productId) {
        String sql = "SELECT od.*, p.product_name " +
                     "FROM order_details od " +
                     "LEFT JOIN products p ON od.product_id = p.product_id " +
                     "WHERE od.order_id = ? AND od.product_id = ?";
        try {
            return jdbcTemplate.queryForObject(sql, ORDER_ITEM_ROW_MAPPER, orderId, productId);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    /**
     * Lấy top sản phẩm bán chạy
     */
    public List<OrderItem> findTopSellingProducts(int limit) {
        String sql = "SELECT od.product_id, p.product_name, " +
                     "SUM(od.quantity) as quantity, " +
                     "AVG(od.unit_price) as unit_price, " +
                     "SUM(od.subtotal) as subtotal, " +
                     "0 as order_id, 0 as order_detail_id " +
                     "FROM order_details od " +
                     "LEFT JOIN products p ON od.product_id = p.product_id " +
                     "GROUP BY od.product_id, p.product_name " +
                     "ORDER BY quantity DESC " +
                     "LIMIT ?";
        return jdbcTemplate.query(sql, ORDER_ITEM_ROW_MAPPER, limit);
    }

    /**
     * Batch insert order items (cho performance tốt hơn khi tạo đơn hàng)
     */
    public int[][] batchSave(List<OrderItem> orderItems) {
        String sql = "INSERT INTO order_details (order_id, product_id, quantity, unit_price, subtotal) " +
                     "VALUES (?, ?, ?, ?, ?)";

        return jdbcTemplate.batchUpdate(sql, orderItems, orderItems.size(),
                (PreparedStatement ps, OrderItem item) -> {
                    ps.setInt(1, item.getOrderId());
                    ps.setInt(2, item.getProductId());
                    ps.setInt(3, item.getQuantity());
                    ps.setDouble(4, item.getPrice());
                    ps.setDouble(5, item.getSubtotal());
                });
    }
}

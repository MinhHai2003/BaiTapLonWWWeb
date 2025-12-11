package com.pawfood.repository;

import com.pawfood.model.Order;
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
public class OrderRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    @Autowired
    private OrderItemRepository orderItemRepository;

    private static final RowMapper<Order> ORDER_ROW_MAPPER = new RowMapper<Order>() {
        @Override
        public Order mapRow(ResultSet rs, int rowNum) throws SQLException {
            Order order = new Order();
            order.setId(rs.getInt("order_id"));
            order.setUserId(rs.getInt("user_id"));

            // Lấy user name và email nếu có join
            try {
                order.setUserName(rs.getString("full_name"));
                order.setUserEmail(rs.getString("email"));
            } catch (SQLException e) {
                // Column không tồn tại, bỏ qua
            }

            order.setTotalAmount(rs.getDouble("total_amount"));
            order.setStatus(rs.getString("status"));
            order.setShippingAddress(rs.getString("shipping_address"));
            order.setPhone(rs.getString("shipping_phone"));
            order.setCreatedAt(rs.getTimestamp("order_date").toLocalDateTime());

            // Updated_at có thể null trong một số query
            try {
                if (rs.getTimestamp("updated_at") != null) {
                    order.setUpdatedAt(rs.getTimestamp("updated_at").toLocalDateTime());
                }
            } catch (SQLException e) {
                // Column không tồn tại, bỏ qua
            }

            return order;
        }
    };

    /**
     * Tìm order theo ID
     */
    public Order findById(Integer id) {
        String sql = "SELECT o.*, u.full_name, u.email " +
                     "FROM orders o " +
                     "LEFT JOIN users u ON o.user_id = u.user_id " +
                     "WHERE o.order_id = ?";
        try {
            return jdbcTemplate.queryForObject(sql, ORDER_ROW_MAPPER, id);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    /**
     * Lấy danh sách orders theo userId (sorted by date DESC)
     */
    public List<Order> findByUserId(Integer userId) {
        String sql = "SELECT o.*, u.full_name, u.email " +
                     "FROM orders o " +
                     "LEFT JOIN users u ON o.user_id = u.user_id " +
                     "WHERE o.user_id = ? " +
                     "ORDER BY o.order_date DESC";
        return jdbcTemplate.query(sql, ORDER_ROW_MAPPER, userId);
    }

    /**
     * Lấy danh sách tất cả orders (sorted by date DESC)
     */
    public List<Order> findAll() {
        String sql = "SELECT o.*, u.full_name, u.email " +
                     "FROM orders o " +
                     "LEFT JOIN users u ON o.user_id = u.user_id " +
                     "ORDER BY o.order_date DESC";
        return jdbcTemplate.query(sql, ORDER_ROW_MAPPER);
    }

    /**
     * Lưu order mới
     * @return orderId của order vừa tạo
     */
    public Integer save(Order order) {
        String sql = "INSERT INTO orders (user_id, total_amount, status, shipping_address, " +
                     "shipping_phone, recipient_name, payment_method, notes) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        KeyHolder keyHolder = new GeneratedKeyHolder();

        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setInt(1, order.getUserId());
            ps.setDouble(2, order.getTotalAmount());
            ps.setString(3, order.getStatus() != null ? order.getStatus() : "pending");
            ps.setString(4, order.getShippingAddress());
            ps.setString(5, order.getPhone());
            ps.setString(6, order.getUserName()); // recipient_name
            ps.setString(7, "cod"); // payment_method - mặc định COD
            ps.setString(8, null); // notes
            return ps;
        }, keyHolder);

        return keyHolder.getKey().intValue();
    }

    /**
     * Cập nhật thông tin order
     */
    public boolean update(Order order) {
        String sql = "UPDATE orders SET total_amount = ?, status = ?, " +
                     "shipping_address = ?, shipping_phone = ?, recipient_name = ? " +
                     "WHERE order_id = ?";

        int rowsAffected = jdbcTemplate.update(sql,
                order.getTotalAmount(),
                order.getStatus(),
                order.getShippingAddress(),
                order.getPhone(),
                order.getUserName(),
                order.getId()
        );

        return rowsAffected > 0;
    }

    /**
     * Cập nhật trạng thái order
     */
    public boolean updateStatus(Integer orderId, String status) {
        String sql = "UPDATE orders SET status = ? WHERE order_id = ?";
        int rowsAffected = jdbcTemplate.update(sql, status, orderId);
        return rowsAffected > 0;
    }

    /**
     * Tìm kiếm orders theo keyword (user name, email, phone, địa chỉ)
     */
    public List<Order> search(String keyword) {
        String sql = "SELECT o.*, u.full_name, u.email " +
                     "FROM orders o " +
                     "LEFT JOIN users u ON o.user_id = u.user_id " +
                     "WHERE u.full_name LIKE ? OR u.email LIKE ? OR " +
                     "o.shipping_phone LIKE ? OR o.shipping_address LIKE ? OR " +
                     "o.recipient_name LIKE ? " +
                     "ORDER BY o.order_date DESC";
        String searchPattern = "%" + keyword + "%";
        return jdbcTemplate.query(sql, ORDER_ROW_MAPPER,
                searchPattern, searchPattern, searchPattern, searchPattern, searchPattern);
    }

    /**
     * Lấy order cùng với chi tiết order items
     */
    public Order getOrderWithDetails(Integer orderId) {
        Order order = findById(orderId);
        if (order != null) {
            List<OrderItem> orderItems = orderItemRepository.findByOrderId(orderId);
            order.setOrderItems(orderItems);
        }
        return order;
    }

    /**
     * Lấy orders theo status
     */
    public List<Order> findByStatus(String status) {
        String sql = "SELECT o.*, u.full_name, u.email " +
                     "FROM orders o " +
                     "LEFT JOIN users u ON o.user_id = u.user_id " +
                     "WHERE o.status = ? " +
                     "ORDER BY o.order_date DESC";
        return jdbcTemplate.query(sql, ORDER_ROW_MAPPER, status);
    }

    /**
     * Đếm tổng số orders
     */
    public int countAll() {
        String sql = "SELECT COUNT(*) FROM orders";
        return jdbcTemplate.queryForObject(sql, Integer.class);
    }

    /**
     * Đếm số orders theo status
     */
    public int countByStatus(String status) {
        String sql = "SELECT COUNT(*) FROM orders WHERE status = ?";
        return jdbcTemplate.queryForObject(sql, Integer.class, status);
    }

    /**
     * Đếm số orders của user
     */
    public int countByUserId(Integer userId) {
        String sql = "SELECT COUNT(*) FROM orders WHERE user_id = ?";
        return jdbcTemplate.queryForObject(sql, Integer.class, userId);
    }

    /**
     * Tính tổng doanh thu
     */
    public Double getTotalRevenue() {
        String sql = "SELECT COALESCE(SUM(total_amount), 0) FROM orders WHERE status = 'completed'";
        return jdbcTemplate.queryForObject(sql, Double.class);
    }

    /**
     * Tính tổng doanh thu của user
     */
    public Double getTotalRevenueByUserId(Integer userId) {
        String sql = "SELECT COALESCE(SUM(total_amount), 0) FROM orders " +
                     "WHERE user_id = ? AND status = 'completed'";
        return jdbcTemplate.queryForObject(sql, Double.class, userId);
    }

    /**
     * Lấy orders gần đây
     */
    public List<Order> findRecent(int limit) {
        String sql = "SELECT o.*, u.full_name, u.email " +
                     "FROM orders o " +
                     "LEFT JOIN users u ON o.user_id = u.user_id " +
                     "ORDER BY o.order_date DESC " +
                     "LIMIT ?";
        return jdbcTemplate.query(sql, ORDER_ROW_MAPPER, limit);
    }

    /**
     * Xóa order (chỉ dùng trong trường hợp đặc biệt)
     */
    public boolean delete(Integer id) {
        String sql = "DELETE FROM orders WHERE order_id = ?";
        int rowsAffected = jdbcTemplate.update(sql, id);
        return rowsAffected > 0;
    }

    /**
     * Hủy order (cập nhật status thành cancelled)
     */
    public boolean cancelOrder(Integer orderId) {
        return updateStatus(orderId, "cancelled");
    }
}

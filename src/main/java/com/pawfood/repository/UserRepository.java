package com.pawfood.repository;

import com.pawfood.model.User;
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
public class UserRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private static final RowMapper<User> USER_ROW_MAPPER = new RowMapper<User>() {
        @Override
        public User mapRow(ResultSet rs, int rowNum) throws SQLException {
            User user = new User();
            user.setId(rs.getInt("user_id"));
            user.setEmail(rs.getString("email"));
            user.setPassword(rs.getString("password"));
            user.setFullName(rs.getString("full_name"));
            user.setPhone(rs.getString("phone"));
            user.setAddress(rs.getString("address"));
            user.setRole(rs.getString("role"));
            user.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());
            user.setUpdatedAt(rs.getTimestamp("updated_at").toLocalDateTime());
            return user;
        }
    };

    /**
     * Tìm user theo email
     */
    public User findByEmail(String email) {
        String sql = "SELECT * FROM users WHERE email = ?";
        try {
            return jdbcTemplate.queryForObject(sql, USER_ROW_MAPPER, email);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    /**
     * Tìm user theo ID
     */
    public User findById(Integer id) {
        String sql = "SELECT * FROM users WHERE user_id = ?";
        try {
            return jdbcTemplate.queryForObject(sql, USER_ROW_MAPPER, id);
        } catch (EmptyResultDataAccessException e) {
            return null;
        }
    }

    /**
     * Lưu user mới vào database
     * @return userId của user vừa tạo
     */
    public Integer save(User user) {
        String sql = "INSERT INTO users (email, password, full_name, phone, address, role, is_active) " +
                     "VALUES (?, ?, ?, ?, ?, ?, TRUE)";

        KeyHolder keyHolder = new GeneratedKeyHolder();

        jdbcTemplate.update(connection -> {
            PreparedStatement ps = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, user.getEmail());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getFullName());
            ps.setString(4, user.getPhone());
            ps.setString(5, user.getAddress());
            ps.setString(6, user.getRole() != null ? user.getRole() : "customer");
            return ps;
        }, keyHolder);

        return keyHolder.getKey().intValue();
    }

    /**
     * Cập nhật thông tin user
     */
    public boolean update(User user) {
        String sql = "UPDATE users SET full_name = ?, phone = ?, address = ?, role = ? " +
                     "WHERE user_id = ?";

        int rowsAffected = jdbcTemplate.update(sql,
                user.getFullName(),
                user.getPhone(),
                user.getAddress(),
                user.getRole(),
                user.getId()
        );

        return rowsAffected > 0;
    }

    /**
     * Cập nhật password của user
     */
    public boolean updatePassword(Integer userId, String hashedPassword) {
        String sql = "UPDATE users SET password = ? WHERE user_id = ?";
        int rowsAffected = jdbcTemplate.update(sql, hashedPassword, userId);
        return rowsAffected > 0;
    }

    /**
     * Xóa user
     */
    public boolean delete(Integer id) {
        String sql = "DELETE FROM users WHERE user_id = ?";
        int rowsAffected = jdbcTemplate.update(sql, id);
        return rowsAffected > 0;
    }

    /**
     * Kiểm tra xem có thể xóa user không (user chưa có đơn hàng nào)
     */
    public boolean canDelete(Integer id) {
        // Kiểm tra role - không được xóa admin
        String checkRoleSql = "SELECT role FROM users WHERE user_id = ?";
        try {
            String role = jdbcTemplate.queryForObject(checkRoleSql, String.class, id);
            if ("admin".equals(role)) {
                return false;
            }
        } catch (EmptyResultDataAccessException e) {
            return false;
        }

        // Kiểm tra xem user có đơn hàng nào không
        String checkOrdersSql = "SELECT COUNT(*) FROM orders WHERE user_id = ?";
        Integer orderCount = jdbcTemplate.queryForObject(checkOrdersSql, Integer.class, id);

        return orderCount == 0;
    }

    /**
     * Lấy danh sách tất cả users
     */
    public List<User> findAll() {
        String sql = "SELECT * FROM users ORDER BY created_at DESC";
        return jdbcTemplate.query(sql, USER_ROW_MAPPER);
    }

    /**
     * Kiểm tra email đã tồn tại chưa
     */
    public boolean existsByEmail(String email) {
        String sql = "SELECT COUNT(*) FROM users WHERE email = ?";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, email);
        return count > 0;
    }

    /**
     * Tìm kiếm users theo keyword (email, full_name, phone)
     */
    public List<User> search(String keyword) {
        String sql = "SELECT * FROM users WHERE " +
                     "email LIKE ? OR full_name LIKE ? OR phone LIKE ? " +
                     "ORDER BY created_at DESC";
        String searchPattern = "%" + keyword + "%";
        return jdbcTemplate.query(sql, USER_ROW_MAPPER, searchPattern, searchPattern, searchPattern);
    }

    /**
     * Lấy danh sách users theo role
     */
    public List<User> findByRole(String role) {
        String sql = "SELECT * FROM users WHERE role = ? ORDER BY created_at DESC";
        return jdbcTemplate.query(sql, USER_ROW_MAPPER, role);
    }

    /**
     * Đếm tổng số users
     */
    public int countAll() {
        String sql = "SELECT COUNT(*) FROM users";
        return jdbcTemplate.queryForObject(sql, Integer.class);
    }

    /**
     * Đếm số users theo role
     */
    public int countByRole(String role) {
        String sql = "SELECT COUNT(*) FROM users WHERE role = ?";
        return jdbcTemplate.queryForObject(sql, Integer.class, role);
    }
}

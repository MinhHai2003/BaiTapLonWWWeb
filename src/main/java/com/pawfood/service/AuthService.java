package com.pawfood.service;

import com.pawfood.model.User;
import com.pawfood.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;

import java.util.logging.Logger;

/**
 * Service xử lý authentication và authorization
 * - Đăng ký tài khoản mới
 * - Đăng nhập
 * - Hash và verify password
 */
@Service
public class AuthService {

    private static final Logger LOGGER = Logger.getLogger(AuthService.class.getName());

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private EmailService emailService;

    private final BCryptPasswordEncoder passwordEncoder = new BCryptPasswordEncoder();

    /**
     * Đăng ký tài khoản mới
     * - Validate email không trùng
     * - Hash password
     * - Lưu vào database
     * - Gửi email chào mừng
     */
    public User register(User user) {
        try {
            // 1. Kiểm tra email đã tồn tại chưa
            if (userRepository.existsByEmail(user.getEmail())) {
                LOGGER.warning("Email đã tồn tại: " + user.getEmail());
                return null;
            }

            // 2. Validate thông tin cơ bản
            if (user.getEmail() == null || user.getEmail().trim().isEmpty()) {
                LOGGER.warning("Email không được để trống");
                return null;
            }

            if (user.getPassword() == null || user.getPassword().trim().isEmpty()) {
                LOGGER.warning("Password không được để trống");
                return null;
            }

            if (user.getFullName() == null || user.getFullName().trim().isEmpty()) {
                LOGGER.warning("Họ tên không được để trống");
                return null;
            }

            // 3. Hash password
            String hashedPassword = hashPassword(user.getPassword());
            user.setPassword(hashedPassword);

            // 4. Set role mặc định là customer nếu chưa có
            if (user.getRole() == null || user.getRole().trim().isEmpty()) {
                user.setRole("customer");
            }

            // 5. Lưu vào database
            Integer userId = userRepository.save(user);
            if (userId == null) {
                LOGGER.severe("Không thể lưu user vào database");
                return null;
            }

            // 6. Lấy thông tin user vừa tạo
            User savedUser = userRepository.findById(userId);

            // 7. Gửi email chào mừng
            try {
                emailService.sendWelcomeEmail(savedUser.getEmail(), savedUser.getFullName());
            } catch (Exception e) {
                LOGGER.warning("Không thể gửi email chào mừng: " + e.getMessage());
                // Vẫn tiếp tục, không fail registration nếu email không gửi được
            }

            LOGGER.info("Đăng ký thành công cho user: " + savedUser.getEmail());
            return savedUser;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi đăng ký: " + e.getMessage());
            return null;
        }
    }

    /**
     * Đăng nhập
     * - Kiểm tra email tồn tại
     * - Verify password
     * - Trả về User nếu thành công, null nếu thất bại
     */
    public User login(String email, String password) {
        try {
            // 1. Validate input
            if (email == null || email.trim().isEmpty()) {
                LOGGER.warning("Email không được để trống");
                return null;
            }

            if (password == null || password.trim().isEmpty()) {
                LOGGER.warning("Password không được để trống");
                return null;
            }

            // 2. Tìm user theo email
            User user = userRepository.findByEmail(email);
            if (user == null) {
                LOGGER.warning("Không tìm thấy user với email: " + email);
                return null;
            }

            // 3. Verify password
            if (!verifyPassword(password, user.getPassword())) {
                LOGGER.warning("Sai mật khẩu cho user: " + email);
                return null;
            }

            LOGGER.info("Đăng nhập thành công: " + email);
            return user;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi đăng nhập: " + e.getMessage());
            return null;
        }
    }

    /**
     * Hash password sử dụng BCrypt
     */
    public String hashPassword(String plainPassword) {
        return passwordEncoder.encode(plainPassword);
    }

    /**
     * Verify password với hash
     */
    public boolean verifyPassword(String plainPassword, String hashedPassword) {
        return passwordEncoder.matches(plainPassword, hashedPassword);
    }

    /**
     * Đổi mật khẩu
     */
    public boolean changePassword(Integer userId, String oldPassword, String newPassword) {
        try {
            // 1. Lấy thông tin user
            User user = userRepository.findById(userId);
            if (user == null) {
                LOGGER.warning("Không tìm thấy user với id: " + userId);
                return false;
            }

            // 2. Verify old password
            if (!verifyPassword(oldPassword, user.getPassword())) {
                LOGGER.warning("Mật khẩu cũ không đúng");
                return false;
            }

            // 3. Validate new password
            if (newPassword == null || newPassword.trim().isEmpty()) {
                LOGGER.warning("Mật khẩu mới không được để trống");
                return false;
            }

            if (newPassword.length() < 6) {
                LOGGER.warning("Mật khẩu mới phải có ít nhất 6 ký tự");
                return false;
            }

            // 4. Hash new password
            String hashedNewPassword = hashPassword(newPassword);

            // 5. Update vào database
            boolean updated = userRepository.updatePassword(userId, hashedNewPassword);
            if (updated) {
                LOGGER.info("Đổi mật khẩu thành công cho user: " + userId);
            }

            return updated;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi đổi mật khẩu: " + e.getMessage());
            return false;
        }
    }

    /**
     * Kiểm tra user có phải admin không
     */
    public boolean isAdmin(User user) {
        return user != null && "admin".equalsIgnoreCase(user.getRole());
    }

    /**
     * Kiểm tra user có phải customer không
     */
    public boolean isCustomer(User user) {
        return user != null && "customer".equalsIgnoreCase(user.getRole());
    }

    /**
     * Validate email format
     */
    public boolean isValidEmail(String email) {
        if (email == null || email.trim().isEmpty()) {
            return false;
        }
        // Simple email regex
        String emailRegex = "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$";
        return email.matches(emailRegex);
    }

    /**
     * Validate password strength
     */
    public boolean isValidPassword(String password) {
        if (password == null || password.trim().isEmpty()) {
            return false;
        }
        // Ít nhất 6 ký tự
        return password.length() >= 6;
    }
}

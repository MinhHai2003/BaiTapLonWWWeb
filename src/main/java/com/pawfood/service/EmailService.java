package com.pawfood.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

import java.util.logging.Logger;

/**
 * Service để gửi email cho người dùng
 * Sử dụng Spring Boot Mail
 */
@Service
public class EmailService {

    private static final Logger LOGGER = Logger.getLogger(EmailService.class.getName());

    @Autowired
    private JavaMailSender mailSender;

    /**
     * Gửi email đơn giản
     */
    public boolean sendEmail(String to, String subject, String text) {
        try {
            SimpleMailMessage message = new SimpleMailMessage();
            message.setFrom("h5studiogl@gmail.com"); // Brevo verified sender
            message.setTo(to);
            message.setSubject(subject);
            message.setText(text);

            mailSender.send(message);
            LOGGER.info("Email đã được gửi đến: " + to);
            return true;
        } catch (Exception e) {
            LOGGER.severe("Lỗi khi gửi email: " + e.getMessage());
            e.printStackTrace();
            return false;
        }
    }

    /**
     * Gửi email chào mừng khi đăng ký tài khoản
     */
    public boolean sendWelcomeEmail(String to, String fullName) {
        String subject = "Chào mừng bạn đến với PawFood!";
        String text = "Xin chào " + fullName + ",\n\n" +
                      "Cảm ơn bạn đã đăng ký tài khoản tại PawFood - Cửa hàng thức ăn cho thú cưng.\n\n" +
                      "Tài khoản của bạn đã được tạo thành công với email: " + to + "\n\n" +
                      "Bạn có thể đăng nhập và bắt đầu mua sắm ngay bây giờ!\n\n" +
                      "Trân trọng,\n" +
                      "Đội ngũ PawFood";

        return sendEmail(to, subject, text);
    }

    /**
     * Gửi email xác nhận đơn hàng
     */
    public boolean sendOrderConfirmationEmail(String to, String fullName, Integer orderId, Double totalAmount) {
        String subject = "Xác nhận đơn hàng #" + orderId + " - PawFood";
        String text = "Xin chào " + fullName + ",\n\n" +
                      "Cảm ơn bạn đã đặt hàng tại PawFood!\n\n" +
                      "Thông tin đơn hàng:\n" +
                      "- Mã đơn hàng: #" + orderId + "\n" +
                      "- Tổng tiền: " + String.format("%,.0f", totalAmount) + " VNĐ\n\n" +
                      "Đơn hàng của bạn đang được xử lý và sẽ được giao trong thời gian sớm nhất.\n\n" +
                      "Bạn có thể theo dõi đơn hàng của mình trong trang \"Đơn hàng của tôi\".\n\n" +
                      "Trân trọng,\n" +
                      "Đội ngũ PawFood";

        return sendEmail(to, subject, text);
    }

    /**
     * Gửi email thông báo cập nhật trạng thái đơn hàng
     */
    public boolean sendOrderStatusUpdateEmail(String to, String fullName, Integer orderId, String status) {
        String statusText;
        switch (status) {
            case "processing":
                statusText = "đang được xử lý";
                break;
            case "completed":
                statusText = "đã hoàn thành";
                break;
            case "cancelled":
                statusText = "đã bị hủy";
                break;
            default:
                statusText = "đang chờ xử lý";
        }

        String subject = "Cập nhật đơn hàng #" + orderId + " - PawFood";
        String text = "Xin chào " + fullName + ",\n\n" +
                      "Đơn hàng #" + orderId + " của bạn " + statusText + ".\n\n" +
                      "Bạn có thể xem chi tiết đơn hàng trong trang \"Đơn hàng của tôi\".\n\n" +
                      "Nếu có bất kỳ thắc mắc nào, vui lòng liên hệ với chúng tôi.\n\n" +
                      "Trân trọng,\n" +
                      "Đội ngũ PawFood";

        return sendEmail(to, subject, text);
    }

    /**
     * Gửi email thông báo đặt lại mật khẩu
     */
    public boolean sendPasswordResetEmail(String to, String fullName, String resetToken) {
        String subject = "Đặt lại mật khẩu - PawFood";
        String text = "Xin chào " + fullName + ",\n\n" +
                      "Chúng tôi nhận được yêu cầu đặt lại mật khẩu cho tài khoản của bạn.\n\n" +
                      "Vui lòng sử dụng mã sau để đặt lại mật khẩu: " + resetToken + "\n\n" +
                      "Mã này có hiệu lực trong 24 giờ.\n\n" +
                      "Nếu bạn không yêu cầu đặt lại mật khẩu, vui lòng bỏ qua email này.\n\n" +
                      "Trân trọng,\n" +
                      "Đội ngũ PawFood";

        return sendEmail(to, subject, text);
    }
}

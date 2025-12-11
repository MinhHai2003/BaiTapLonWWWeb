package com.pawfood.service;

import com.pawfood.model.CartItem;
import com.pawfood.model.Order;
import com.pawfood.model.OrderItem;
import com.pawfood.model.User;
import com.pawfood.repository.OrderRepository;
import com.pawfood.repository.OrderItemRepository;
import com.pawfood.repository.ProductRepository;
import com.pawfood.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;
import java.util.logging.Logger;

/**
 * Service xử lý business logic cho Order
 * - Tạo đơn hàng từ giỏ hàng
 * - Cập nhật trạng thái đơn hàng
 * - Quản lý order items
 * - Gửi email thông báo
 */
@Service
public class OrderService {

    private static final Logger LOGGER = Logger.getLogger(OrderService.class.getName());

    @Autowired
    private OrderRepository orderRepository;

    @Autowired
    private OrderItemRepository orderItemRepository;

    @Autowired
    private ProductRepository productRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private EmailService emailService;

    /**
     * Tạo đơn hàng mới từ giỏ hàng
     * - Validate user và cart items
     * - Tạo order
     * - Tạo order items
     * - Giảm stock
     * - Gửi email xác nhận
     */
    @Transactional
    public Integer createOrder(Integer userId, List<CartItem> cartItems, String shippingAddress, String phone) {
        try {
            // 1. Validate input
            if (userId == null || userId <= 0) {
                LOGGER.warning("User ID không hợp lệ");
                return null;
            }

            if (cartItems == null || cartItems.isEmpty()) {
                LOGGER.warning("Giỏ hàng trống");
                return null;
            }

            if (shippingAddress == null || shippingAddress.trim().isEmpty()) {
                LOGGER.warning("Địa chỉ giao hàng không được để trống");
                return null;
            }

            if (phone == null || phone.trim().isEmpty()) {
                LOGGER.warning("Số điện thoại không được để trống");
                return null;
            }

            // 2. Lấy thông tin user
            User user = userRepository.findById(userId);
            if (user == null) {
                LOGGER.warning("Không tìm thấy user với ID: " + userId);
                return null;
            }

            // 3. Validate tất cả products trong cart còn đủ hàng
            for (CartItem item : cartItems) {
                if (!productRepository.hasEnoughStock(item.getProductId(), item.getQuantity())) {
                    LOGGER.warning("Sản phẩm " + item.getProductName() + " không đủ hàng");
                    return null;
                }
            }

            // 4. Tính tổng tiền
            double totalAmount = 0;
            for (CartItem item : cartItems) {
                totalAmount += item.getSubtotal();
            }

            // 5. Tạo order
            Order order = new Order();
            order.setUserId(userId);
            order.setUserName(user.getFullName());
            order.setTotalAmount(totalAmount);
            order.setStatus("pending");
            order.setShippingAddress(shippingAddress);
            order.setPhone(phone);

            Integer orderId = orderRepository.save(order);
            if (orderId == null) {
                LOGGER.severe("Không thể tạo order");
                return null;
            }

            // 6. Tạo order items và giảm stock
            List<OrderItem> orderItems = new ArrayList<>();
            for (CartItem cartItem : cartItems) {
                // Tạo order item
                OrderItem orderItem = new OrderItem();
                orderItem.setOrderId(orderId);
                orderItem.setProductId(cartItem.getProductId());
                orderItem.setProductName(cartItem.getProductName());
                orderItem.setPrice(cartItem.getPrice());
                orderItem.setQuantity(cartItem.getQuantity());
                orderItem.setSubtotal(cartItem.getSubtotal());

                orderItems.add(orderItem);

                // Giảm stock
                boolean stockDecreased = productRepository.decreaseStock(
                        cartItem.getProductId(),
                        cartItem.getQuantity()
                );

                if (!stockDecreased) {
                    LOGGER.severe("Không thể giảm stock cho product: " + cartItem.getProductName());
                    throw new RuntimeException("Không thể giảm stock");
                }
            }

            // Batch insert order items
            orderItemRepository.batchSave(orderItems);

            // 7. Gửi email xác nhận đơn hàng
            try {
                emailService.sendOrderConfirmationEmail(
                        user.getEmail(),
                        user.getFullName(),
                        orderId,
                        totalAmount
                );
            } catch (Exception e) {
                LOGGER.warning("Không thể gửi email xác nhận: " + e.getMessage());
                // Không fail transaction nếu email không gửi được
            }

            LOGGER.info("Tạo đơn hàng thành công với ID: " + orderId);
            return orderId;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi tạo đơn hàng: " + e.getMessage());
            throw new RuntimeException("Lỗi khi tạo đơn hàng", e);
        }
    }

    /**
     * Lấy danh sách orders của user
     */
    public List<Order> getOrdersByUserId(Integer userId) {
        if (userId == null || userId <= 0) {
            LOGGER.warning("User ID không hợp lệ");
            return List.of();
        }
        return orderRepository.findByUserId(userId);
    }

    /**
     * Lấy tất cả orders (cho admin)
     */
    public List<Order> getAllOrders() {
        return orderRepository.findAll();
    }

    /**
     * Đếm tổng số orders
     */
    public int countAllOrders() {
        return orderRepository.findAll().size();
    }

    /**
     * Lấy order theo ID với chi tiết order items
     */
    public Order getOrderById(Integer orderId) {
        if (orderId == null || orderId <= 0) {
            LOGGER.warning("Order ID không hợp lệ");
            return null;
        }
        return orderRepository.getOrderWithDetails(orderId);
    }

    /**
     * Cập nhật trạng thái đơn hàng
     * - Gửi email thông báo khi thay đổi status
     */
    @Transactional
    public boolean updateOrderStatus(Integer orderId, String status) {
        try {
            if (orderId == null || orderId <= 0) {
                LOGGER.warning("Order ID không hợp lệ");
                return false;
            }

            if (status == null || status.trim().isEmpty()) {
                LOGGER.warning("Status không được để trống");
                return false;
            }

            // Validate status
            if (!isValidStatus(status)) {
                LOGGER.warning("Status không hợp lệ: " + status);
                return false;
            }

            // Lấy thông tin order
            Order order = orderRepository.findById(orderId);
            if (order == null) {
                LOGGER.warning("Không tìm thấy order với ID: " + orderId);
                return false;
            }

            // Nếu hủy đơn hàng, hoàn lại stock
            if ("cancelled".equals(status) && !"cancelled".equals(order.getStatus())) {
                List<OrderItem> orderItems = orderItemRepository.findByOrderId(orderId);
                for (OrderItem item : orderItems) {
                    productRepository.increaseStock(item.getProductId(), item.getQuantity());
                }
            }

            // Cập nhật status
            boolean updated = orderRepository.updateStatus(orderId, status);
            if (!updated) {
                LOGGER.warning("Không thể cập nhật status");
                return false;
            }

            // Gửi email thông báo
            try {
                User user = userRepository.findById(order.getUserId());
                if (user != null) {
                    emailService.sendOrderStatusUpdateEmail(
                            user.getEmail(),
                            user.getFullName(),
                            orderId,
                            status
                    );
                }
            } catch (Exception e) {
                LOGGER.warning("Không thể gửi email thông báo: " + e.getMessage());
                // Không fail transaction nếu email không gửi được
            }

            LOGGER.info("Cập nhật status đơn hàng " + orderId + " thành " + status);
            return true;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi cập nhật status: " + e.getMessage());
            return false;
        }
    }

    /**
     * Cập nhật số lượng của order item
     * - Cập nhật stock tương ứng
     * - Cập nhật tổng tiền của order
     */
    @Transactional
    public boolean updateOrderItem(Integer orderItemId, int newQuantity) {
        try {
            if (orderItemId == null || orderItemId <= 0) {
                LOGGER.warning("Order item ID không hợp lệ");
                return false;
            }

            if (newQuantity < 0) {
                LOGGER.warning("Số lượng không hợp lệ: " + newQuantity);
                return false;
            }

            // Lấy thông tin order item
            OrderItem orderItem = orderItemRepository.findById(orderItemId);
            if (orderItem == null) {
                LOGGER.warning("Không tìm thấy order item với ID: " + orderItemId);
                return false;
            }

            int oldQuantity = orderItem.getQuantity();
            int quantityDiff = newQuantity - oldQuantity;

            // Nếu số lượng tăng, kiểm tra stock
            if (quantityDiff > 0) {
                if (!productRepository.hasEnoughStock(orderItem.getProductId(), quantityDiff)) {
                    LOGGER.warning("Không đủ hàng để tăng số lượng");
                    return false;
                }
                // Giảm stock thêm
                productRepository.decreaseStock(orderItem.getProductId(), quantityDiff);
            }
            // Nếu số lượng giảm, hoàn lại stock
            else if (quantityDiff < 0) {
                productRepository.increaseStock(orderItem.getProductId(), Math.abs(quantityDiff));
            }

            // Cập nhật order item
            boolean updated = orderItemRepository.updateQuantity(orderItemId, newQuantity);
            if (!updated) {
                LOGGER.warning("Không thể cập nhật order item");
                return false;
            }

            // Cập nhật lại tổng tiền của order
            Integer orderId = orderItem.getOrderId();
            Double newTotal = orderItemRepository.calculateTotalByOrderId(orderId);
            Order order = orderRepository.findById(orderId);
            if (order != null) {
                order.setTotalAmount(newTotal);
                orderRepository.update(order);
            }

            LOGGER.info("Cập nhật order item thành công");
            return true;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi cập nhật order item: " + e.getMessage());
            throw new RuntimeException("Lỗi khi cập nhật order item", e);
        }
    }

    /**
     * Tìm kiếm orders
     */
    public List<Order> searchOrders(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return getAllOrders();
        }
        return orderRepository.search(keyword.trim());
    }

    /**
     * Lấy orders theo status
     */
    public List<Order> getOrdersByStatus(String status) {
        if (status == null || status.trim().isEmpty()) {
            return getAllOrders();
        }
        return orderRepository.findByStatus(status);
    }

    /**
     * Hủy đơn hàng
     */
    @Transactional
    public boolean cancelOrder(Integer orderId) {
        return updateOrderStatus(orderId, "cancelled");
    }

    /**
     * Hoàn thành đơn hàng
     */
    @Transactional
    public boolean completeOrder(Integer orderId) {
        return updateOrderStatus(orderId, "completed");
    }

    /**
     * Đếm số orders theo status
     */
    public int countOrdersByStatus(String status) {
        return orderRepository.countByStatus(status);
    }

    /**
     * Tính tổng doanh thu
     */
    public Double getTotalRevenue() {
        return orderRepository.getTotalRevenue();
    }

    /**
     * Validate status
     */
    private boolean isValidStatus(String status) {
        return "pending".equals(status) ||
               "processing".equals(status) ||
               "completed".equals(status) ||
               "cancelled".equals(status);
    }

    /**
     * Lấy orders gần đây
     */
    public List<Order> getRecentOrders(int limit) {
        if (limit <= 0) {
            limit = 10;
        }
        return orderRepository.findRecent(limit);
    }
}

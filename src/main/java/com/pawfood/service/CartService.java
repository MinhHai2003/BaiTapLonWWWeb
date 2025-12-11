package com.pawfood.service;

import com.pawfood.model.CartItem;
import com.pawfood.model.Product;
import com.pawfood.repository.ProductRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import jakarta.servlet.http.HttpSession;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.logging.Logger;

/**
 * Service xử lý giỏ hàng (Session-based)
 * - Thêm/xóa/cập nhật sản phẩm trong giỏ
 * - Tính tổng tiền
 * - Quản lý session
 */
@Service
public class CartService {

    private static final Logger LOGGER = Logger.getLogger(CartService.class.getName());
    private static final String CART_SESSION_KEY = "SHOPPING_CART";

    @Autowired
    private ProductRepository productRepository;

    /**
     * Thêm sản phẩm vào giỏ hàng
     */
    public boolean addToCart(HttpSession session, Integer productId, int quantity) {
        try {
            if (productId == null || productId <= 0) {
                LOGGER.warning("Product ID không hợp lệ: " + productId);
                return false;
            }

            if (quantity <= 0) {
                LOGGER.warning("Số lượng phải lớn hơn 0");
                return false;
            }

            // Lấy thông tin product
            Product product = productRepository.findById(productId);
            if (product == null) {
                LOGGER.warning("Không tìm thấy product với ID: " + productId);
                return false;
            }

            // Kiểm tra sản phẩm có đủ hàng không
            if (!productRepository.hasEnoughStock(productId, quantity)) {
                Integer stockQuantity = productRepository.getStockQuantity(productId);
                LOGGER.warning("Không đủ hàng. Còn lại: " + stockQuantity);
                return false;
            }

            // Lấy giỏ hàng từ session
            Map<Integer, CartItem> cart = getCartFromSession(session);

            // Nếu sản phẩm đã có trong giỏ, tăng số lượng
            if (cart.containsKey(productId)) {
                CartItem existingItem = cart.get(productId);
                int newQuantity = existingItem.getQuantity() + quantity;

                // Kiểm tra lại stock với số lượng mới
                if (!productRepository.hasEnoughStock(productId, newQuantity)) {
                    Integer stockQuantity = productRepository.getStockQuantity(productId);
                    LOGGER.warning("Không đủ hàng cho số lượng yêu cầu. Còn lại: " + stockQuantity);
                    return false;
                }

                existingItem.setQuantity(newQuantity);
            } else {
                // Thêm sản phẩm mới vào giỏ
                CartItem newItem = new CartItem(
                        product.getId(),
                        product.getName(),
                        product.getPrice(),
                        quantity,
                        product.getImageUrl()
                );
                cart.put(productId, newItem);
            }

            // Lưu giỏ hàng vào session
            session.setAttribute(CART_SESSION_KEY, cart);

            LOGGER.info("Đã thêm " + quantity + " sản phẩm " + product.getName() + " vào giỏ hàng");
            return true;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi thêm vào giỏ hàng: " + e.getMessage());
            return false;
        }
    }

    /**
     * Lấy danh sách items trong giỏ hàng
     */
    public List<CartItem> getCart(HttpSession session) {
        Map<Integer, CartItem> cart = getCartFromSession(session);
        return new ArrayList<>(cart.values());
    }

    /**
     * Cập nhật số lượng của item trong giỏ hàng
     * Nếu quantity = 0, xóa item khỏi giỏ
     */
    public boolean updateCartItem(HttpSession session, Integer productId, int quantity) {
        try {
            if (productId == null || productId <= 0) {
                LOGGER.warning("Product ID không hợp lệ: " + productId);
                return false;
            }

            // Lấy giỏ hàng từ session
            Map<Integer, CartItem> cart = getCartFromSession(session);

            // Kiểm tra sản phẩm có trong giỏ không
            if (!cart.containsKey(productId)) {
                LOGGER.warning("Sản phẩm không có trong giỏ hàng");
                return false;
            }

            // Nếu quantity = 0, xóa khỏi giỏ
            if (quantity == 0) {
                return removeFromCart(session, productId);
            }

            // Kiểm tra quantity hợp lệ
            if (quantity < 0) {
                LOGGER.warning("Số lượng không hợp lệ: " + quantity);
                return false;
            }

            // Kiểm tra sản phẩm có đủ hàng không
            if (!productRepository.hasEnoughStock(productId, quantity)) {
                Integer stockQuantity = productRepository.getStockQuantity(productId);
                LOGGER.warning("Không đủ hàng. Còn lại: " + stockQuantity);
                return false;
            }

            // Cập nhật số lượng
            CartItem item = cart.get(productId);
            item.setQuantity(quantity);

            // Lưu giỏ hàng vào session
            session.setAttribute(CART_SESSION_KEY, cart);

            LOGGER.info("Đã cập nhật số lượng sản phẩm " + item.getProductName() + " thành " + quantity);
            return true;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi cập nhật giỏ hàng: " + e.getMessage());
            return false;
        }
    }

    /**
     * Xóa sản phẩm khỏi giỏ hàng
     */
    public boolean removeFromCart(HttpSession session, Integer productId) {
        try {
            if (productId == null || productId <= 0) {
                LOGGER.warning("Product ID không hợp lệ: " + productId);
                return false;
            }

            // Lấy giỏ hàng từ session
            Map<Integer, CartItem> cart = getCartFromSession(session);

            // Xóa sản phẩm
            CartItem removedItem = cart.remove(productId);
            if (removedItem == null) {
                LOGGER.warning("Sản phẩm không có trong giỏ hàng");
                return false;
            }

            // Lưu giỏ hàng vào session
            session.setAttribute(CART_SESSION_KEY, cart);

            LOGGER.info("Đã xóa sản phẩm " + removedItem.getProductName() + " khỏi giỏ hàng");
            return true;

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi xóa khỏi giỏ hàng: " + e.getMessage());
            return false;
        }
    }

    /**
     * Xóa toàn bộ giỏ hàng
     */
    public void clearCart(HttpSession session) {
        session.removeAttribute(CART_SESSION_KEY);
        LOGGER.info("Đã xóa toàn bộ giỏ hàng");
    }

    /**
     * Tính tổng tiền trong giỏ hàng
     */
    public Double getCartTotal(HttpSession session) {
        List<CartItem> items = getCart(session);
        double total = 0;
        for (CartItem item : items) {
            total += item.getSubtotal();
        }
        return total;
    }

    /**
     * Đếm số lượng items trong giỏ hàng
     */
    public int getCartItemCount(HttpSession session) {
        List<CartItem> items = getCart(session);
        int count = 0;
        for (CartItem item : items) {
            count += item.getQuantity();
        }
        return count;
    }

    /**
     * Kiểm tra giỏ hàng có trống không
     */
    public boolean isCartEmpty(HttpSession session) {
        return getCart(session).isEmpty();
    }

    /**
     * Validate giỏ hàng trước khi checkout
     * - Kiểm tra tất cả sản phẩm còn tồn tại
     * - Kiểm tra tất cả sản phẩm còn đủ hàng
     */
    public boolean validateCart(HttpSession session) {
        List<CartItem> items = getCart(session);

        for (CartItem item : items) {
            // Kiểm tra sản phẩm còn tồn tại
            Product product = productRepository.findById(item.getProductId());
            if (product == null) {
                LOGGER.warning("Sản phẩm " + item.getProductName() + " không còn tồn tại");
                return false;
            }

            // Kiểm tra còn đủ hàng
            if (!productRepository.hasEnoughStock(item.getProductId(), item.getQuantity())) {
                Integer stockQuantity = productRepository.getStockQuantity(item.getProductId());
                LOGGER.warning("Sản phẩm " + item.getProductName() + " không đủ hàng. Còn lại: " + stockQuantity);
                return false;
            }

            // Cập nhật giá mới nhất (nếu giá thay đổi)
            if (!product.getPrice().equals(item.getPrice())) {
                item.setPrice(product.getPrice());
                LOGGER.info("Đã cập nhật giá mới cho sản phẩm: " + item.getProductName());
            }
        }

        // Lưu lại giỏ hàng sau khi validate
        Map<Integer, CartItem> cart = new HashMap<>();
        for (CartItem item : items) {
            cart.put(item.getProductId(), item);
        }
        session.setAttribute(CART_SESSION_KEY, cart);

        return true;
    }

    /**
     * Lấy giỏ hàng từ session
     * Nếu chưa có, tạo mới
     */
    @SuppressWarnings("unchecked")
    private Map<Integer, CartItem> getCartFromSession(HttpSession session) {
        Object cartObj = session.getAttribute(CART_SESSION_KEY);
        if (cartObj instanceof Map) {
            return (Map<Integer, CartItem>) cartObj;
        }
        return new HashMap<>();
    }
}

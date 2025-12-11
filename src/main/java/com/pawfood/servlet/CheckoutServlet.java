package com.pawfood.servlet;

import com.pawfood.model.CartItem;
import com.pawfood.model.User;
import com.pawfood.service.CartService;
import com.pawfood.service.OrderService;
import org.springframework.context.ApplicationContext;
import org.springframework.web.context.support.WebApplicationContextUtils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.logging.Logger;

/**
 * CheckoutServlet - Thanh toán
 * URL: /checkout
 * GET: Hiển thị form checkout (kiểm tra login + cart không rỗng)
 * POST: Tạo đơn hàng
 */
@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(CheckoutServlet.class.getName());

    private CartService cartService;
    private OrderService orderService;

    @Override
    public void init() throws ServletException {
        super.init();
        ApplicationContext context = WebApplicationContextUtils
                .getWebApplicationContext(getServletContext());
        this.cartService = context.getBean(CartService.class);
        this.orderService = context.getBean(OrderService.class);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();

            // 1. Kiểm tra user đã đăng nhập chưa
            User user = (User) session.getAttribute("user");
            if (user == null) {
                // Chưa đăng nhập, redirect to login với redirect URL
                String redirectUrl = request.getContextPath() + "/checkout";
                response.sendRedirect(request.getContextPath() + "/login?redirect=" + redirectUrl);
                return;
            }

            // 2. Kiểm tra giỏ hàng có sản phẩm không
            List<CartItem> cartItems = cartService.getCart(session);
            if (cartItems.isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/cart");
                return;
            }

            // 3. Validate giỏ hàng (kiểm tra stock, giá)
            if (!cartService.validateCart(session)) {
                request.setAttribute("error", "Có sản phẩm trong giỏ không còn đủ hàng hoặc giá đã thay đổi");
                response.sendRedirect(request.getContextPath() + "/cart");
                return;
            }

            // 4. Tính tổng tiền
            Double cartTotal = cartService.getCartTotal(session);

            // 5. Set attributes
            request.setAttribute("cartItems", cartItems);
            request.setAttribute("cartTotal", cartTotal);
            request.setAttribute("user", user);
            request.setAttribute("pageTitle", "Thanh toán");

            // Forward to checkout.jsp
            request.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(request, response);

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi hiển thị trang checkout: " + e.getMessage());
            request.setAttribute("error", "Không thể tải trang thanh toán");
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            HttpSession session = request.getSession();

            // 1. Kiểm tra user đã đăng nhập chưa
            User user = (User) session.getAttribute("user");
            if (user == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }

            // 2. Lấy thông tin từ form
            String shippingAddress = request.getParameter("shippingAddress");
            String phone = request.getParameter("phone");
            String notes = request.getParameter("notes");

            // 3. Validate input
            if (shippingAddress == null || shippingAddress.trim().isEmpty()) {
                request.setAttribute("error", "Địa chỉ giao hàng không được để trống");
                forwardToCheckoutPage(request, response);
                return;
            }

            if (phone == null || phone.trim().isEmpty()) {
                request.setAttribute("error", "Số điện thoại không được để trống");
                forwardToCheckoutPage(request, response);
                return;
            }

            // 4. Lấy giỏ hàng
            List<CartItem> cartItems = cartService.getCart(session);
            if (cartItems.isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/cart");
                return;
            }

            // 5. Validate giỏ hàng trước khi tạo order
            if (!cartService.validateCart(session)) {
                request.setAttribute("error", "Có sản phẩm trong giỏ không còn đủ hàng");
                forwardToCheckoutPage(request, response);
                return;
            }

            // 6. Tạo đơn hàng
            Integer orderId = orderService.createOrder(
                user.getId(),
                cartItems,
                shippingAddress.trim(),
                phone.trim()
            );

            if (orderId != null) {
                // Tạo đơn hàng thành công

                // Xóa giỏ hàng
                cartService.clearCart(session);

                // Set success message
                session.setAttribute("successMessage", "Đặt hàng thành công! Mã đơn hàng: " + orderId);

                // Redirect to order success page
                response.sendRedirect(request.getContextPath() + "/order-success?orderId=" + orderId);
            } else {
                // Tạo đơn hàng thất bại
                request.setAttribute("error", "Không thể tạo đơn hàng. Vui lòng thử lại sau.");
                forwardToCheckoutPage(request, response);
            }

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi xử lý checkout: " + e.getMessage());
            request.setAttribute("error", "Có lỗi xảy ra khi đặt hàng. Vui lòng thử lại sau.");
            forwardToCheckoutPage(request, response);
        }
    }

    /**
     * Helper method để forward về trang checkout với data
     */
    private void forwardToCheckoutPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();

        // Lấy lại cart items và total
        List<CartItem> cartItems = cartService.getCart(session);
        Double cartTotal = cartService.getCartTotal(session);
        User user = (User) session.getAttribute("user");

        request.setAttribute("cartItems", cartItems);
        request.setAttribute("cartTotal", cartTotal);
        request.setAttribute("user", user);
        request.setAttribute("pageTitle", "Thanh toán");

        // Giữ lại dữ liệu đã nhập
        request.setAttribute("shippingAddress", request.getParameter("shippingAddress"));
        request.setAttribute("phone", request.getParameter("phone"));
        request.setAttribute("notes", request.getParameter("notes"));

        request.getRequestDispatcher("/WEB-INF/views/checkout.jsp").forward(request, response);
    }
}

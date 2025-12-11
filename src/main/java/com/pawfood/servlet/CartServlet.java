package com.pawfood.servlet;

import com.pawfood.model.CartItem;
import com.pawfood.service.CartService;
import com.google.gson.Gson;
import org.springframework.context.ApplicationContext;
import org.springframework.web.context.support.WebApplicationContextUtils;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.logging.Logger;

/**
 * CartServlet - Giỏ hàng
 * URL: /cart
 * GET: Hiển thị giỏ hàng
 * POST: Add/Update/Remove items (AJAX)
 */
@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private static final Logger LOGGER = Logger.getLogger(CartServlet.class.getName());
    private final Gson gson = new Gson();

    private CartService cartService;

    @Override
    public void init() throws ServletException {
        super.init();
        ApplicationContext context = WebApplicationContextUtils
                .getWebApplicationContext(getServletContext());
        this.cartService = context.getBean(CartService.class);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            // Lấy giỏ hàng từ session
            List<CartItem> cartItems = cartService.getCart(request.getSession());

            // Tính tổng tiền
            Double cartTotal = cartService.getCartTotal(request.getSession());

            // Đếm số lượng items
            int cartItemCount = cartService.getCartItemCount(request.getSession());

            // Set attributes
            request.setAttribute("cartItems", cartItems);
            request.setAttribute("cartTotal", cartTotal);
            request.setAttribute("cartItemCount", cartItemCount);
            request.setAttribute("pageTitle", "Giỏ hàng");

            // Forward to cart.jsp
            request.getRequestDispatcher("/WEB-INF/views/cart.jsp").forward(request, response);

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi hiển thị giỏ hàng: " + e.getMessage());
            request.setAttribute("error", "Không thể tải giỏ hàng");
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try {
            String action = request.getParameter("action");
            String productIdParam = request.getParameter("productId");

            if (action == null || productIdParam == null) {
                sendJsonResponse(response, false, "Thiếu thông tin yêu cầu", null);
                return;
            }

            Integer productId;
            try {
                productId = Integer.parseInt(productIdParam);
            } catch (NumberFormatException e) {
                sendJsonResponse(response, false, "Product ID không hợp lệ", null);
                return;
            }

            boolean success = false;
            String message = "";

            switch (action) {
                case "add":
                    String quantityParam = request.getParameter("quantity");
                    int quantity = 1;
                    if (quantityParam != null) {
                        try {
                            quantity = Integer.parseInt(quantityParam);
                        } catch (NumberFormatException e) {
                            quantity = 1;
                        }
                    }

                    success = cartService.addToCart(request.getSession(), productId, quantity);
                    message = success ? "Đã thêm vào giỏ hàng" : "Không thể thêm vào giỏ hàng";
                    break;

                case "update":
                    String newQuantityParam = request.getParameter("quantity");
                    if (newQuantityParam == null) {
                        sendJsonResponse(response, false, "Thiếu số lượng", null);
                        return;
                    }

                    int newQuantity;
                    try {
                        newQuantity = Integer.parseInt(newQuantityParam);
                    } catch (NumberFormatException e) {
                        sendJsonResponse(response, false, "Số lượng không hợp lệ", null);
                        return;
                    }

                    success = cartService.updateCartItem(request.getSession(), productId, newQuantity);
                    message = success ? "Đã cập nhật giỏ hàng" : "Không thể cập nhật giỏ hàng";
                    break;

                case "remove":
                    success = cartService.removeFromCart(request.getSession(), productId);
                    message = success ? "Đã xóa khỏi giỏ hàng" : "Không thể xóa khỏi giỏ hàng";
                    break;

                default:
                    sendJsonResponse(response, false, "Hành động không hợp lệ", null);
                    return;
            }

            // Tính toán lại giỏ hàng sau khi thay đổi
            Map<String, Object> data = new HashMap<>();
            data.put("cartItemCount", cartService.getCartItemCount(request.getSession()));
            data.put("cartTotal", cartService.getCartTotal(request.getSession()));

            sendJsonResponse(response, success, message, data);

        } catch (Exception e) {
            LOGGER.severe("Lỗi khi xử lý giỏ hàng: " + e.getMessage());
            sendJsonResponse(response, false, "Có lỗi xảy ra, vui lòng thử lại", null);
        }
    }

    /**
     * Helper method để gửi JSON response
     */
    private void sendJsonResponse(HttpServletResponse response, boolean success,
                                   String message, Map<String, Object> data) throws IOException {
        Map<String, Object> jsonResponse = new HashMap<>();
        jsonResponse.put("success", success);
        jsonResponse.put("message", message);

        if (data != null) {
            jsonResponse.putAll(data);
        }

        PrintWriter out = response.getWriter();
        out.print(gson.toJson(jsonResponse));
        out.flush();
    }
}

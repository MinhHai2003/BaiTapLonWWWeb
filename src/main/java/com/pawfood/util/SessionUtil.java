package com.pawfood.util;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

public class SessionUtil {

    // Session attribute keys
    public static final String CART = "cart";
    public static final String USER = "user";
    public static final String USER_ID = "userId";
    public static final String USER_NAME = "userName";
    public static final String USER_EMAIL = "userEmail";
    public static final String USER_ROLE = "userRole";
    public static final String MESSAGE = "message";
    public static final String ERROR = "error";

    /**
     * Lấy session từ request
     */
    public static HttpSession getSession(HttpServletRequest request) {
        return request.getSession();
    }

    /**
     * Lấy session với tùy chọn tạo mới
     */
    public static HttpSession getSession(HttpServletRequest request, boolean create) {
        return request.getSession(create);
    }

    /**
     * Lấy giá trị từ session
     */
    public static Object getAttribute(HttpServletRequest request, String key) {
        HttpSession session = getSession(request, false);
        if (session != null) {
            return session.getAttribute(key);
        }
        return null;
    }

    /**
     * Set giá trị vào session
     */
    public static void setAttribute(HttpServletRequest request, String key, Object value) {
        HttpSession session = getSession(request);
        session.setAttribute(key, value);
    }

    /**
     * Xóa attribute khỏi session
     */
    public static void removeAttribute(HttpServletRequest request, String key) {
        HttpSession session = getSession(request, false);
        if (session != null) {
            session.removeAttribute(key);
        }
    }

    /**
     * Xóa toàn bộ session
     */
    public static void invalidateSession(HttpServletRequest request) {
        HttpSession session = getSession(request, false);
        if (session != null) {
            session.invalidate();
        }
    }

    /**
     * Kiểm tra user đã đăng nhập chưa
     */
    public static boolean isLoggedIn(HttpServletRequest request) {
        Object userId = getAttribute(request, USER_ID);
        return userId != null;
    }

    /**
     * Kiểm tra user có phải admin không
     */
    public static boolean isAdmin(HttpServletRequest request) {
        if (!isLoggedIn(request)) {
            return false;
        }
        String role = (String) getAttribute(request, USER_ROLE);
        return "admin".equalsIgnoreCase(role);
    }

    /**
     * Lấy userId từ session
     */
    public static Integer getUserId(HttpServletRequest request) {
        Object userId = getAttribute(request, USER_ID);
        if (userId instanceof Integer) {
            return (Integer) userId;
        }
        return null;
    }

    /**
     * Set thông báo thành công
     */
    public static void setSuccessMessage(HttpServletRequest request, String message) {
        setAttribute(request, MESSAGE, message);
    }

    /**
     * Set thông báo lỗi
     */
    public static void setErrorMessage(HttpServletRequest request, String error) {
        setAttribute(request, ERROR, error);
    }

    /**
     * Lấy và xóa thông báo thành công
     */
    public static String getAndRemoveSuccessMessage(HttpServletRequest request) {
        String message = (String) getAttribute(request, MESSAGE);
        removeAttribute(request, MESSAGE);
        return message;
    }

    /**
     * Lấy và xóa thông báo lỗi
     */
    public static String getAndRemoveErrorMessage(HttpServletRequest request) {
        String error = (String) getAttribute(request, ERROR);
        removeAttribute(request, ERROR);
        return error;
    }
}

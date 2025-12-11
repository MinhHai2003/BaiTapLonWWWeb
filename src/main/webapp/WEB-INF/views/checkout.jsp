<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle} - PawFood</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen flex flex-col">

    <!-- Header -->
    <jsp:include page="/components/Header.jsp" />

    <!-- Main Content -->
    <main class="flex-1">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">

            <h1 class="text-2xl font-semibold text-gray-900 mb-6">Thanh toán</h1>

            <!-- Error Message -->
            <c:if test="${not empty error}">
                <div class="mb-6 bg-red-50 border border-red-200 rounded-md p-4">
                    <p class="text-sm text-red-800">${error}</p>
                </div>
            </c:if>

            <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

                <!-- Shipping Information Form -->
                <div class="lg:col-span-2">
                    <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
                        <h2 class="text-lg font-semibold text-gray-900 mb-6">Thông tin giao hàng</h2>

                        <form method="POST" action="${pageContext.request.contextPath}/checkout" id="checkoutForm">

                            <!-- Full Name (Pre-filled) -->
                            <div class="mb-4">
                                <label class="block text-sm font-medium text-gray-900 mb-2">
                                    Họ và tên
                                </label>
                                <input
                                    type="text"
                                    value="${user.fullName}"
                                    disabled
                                    class="w-full px-3 py-2 border border-gray-300 rounded-md bg-gray-50 text-gray-600"
                                />
                            </div>

                            <!-- Email (Pre-filled) -->
                            <div class="mb-4">
                                <label class="block text-sm font-medium text-gray-900 mb-2">
                                    Email
                                </label>
                                <input
                                    type="email"
                                    value="${user.email}"
                                    disabled
                                    class="w-full px-3 py-2 border border-gray-300 rounded-md bg-gray-50 text-gray-600"
                                />
                            </div>

                            <!-- Phone -->
                            <div class="mb-4">
                                <label for="phone" class="block text-sm font-medium text-gray-900 mb-2">
                                    Số điện thoại <span class="text-red-500">*</span>
                                </label>
                                <input
                                    type="tel"
                                    id="phone"
                                    name="phone"
                                    value="${phone != null ? phone : user.phone}"
                                    required
                                    placeholder="0123456789"
                                    class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                                />
                            </div>

                            <!-- Shipping Address -->
                            <div class="mb-4">
                                <label for="shippingAddress" class="block text-sm font-medium text-gray-900 mb-2">
                                    Địa chỉ giao hàng <span class="text-red-500">*</span>
                                </label>
                                <textarea
                                    id="shippingAddress"
                                    name="shippingAddress"
                                    rows="3"
                                    required
                                    placeholder="Số nhà, tên đường, phường/xã, quận/huyện, tỉnh/thành phố"
                                    class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 resize-vertical"
                                >${shippingAddress != null ? shippingAddress : user.address}</textarea>
                            </div>

                            <!-- Notes -->
                            <div class="mb-6">
                                <label for="notes" class="block text-sm font-medium text-gray-900 mb-2">
                                    Ghi chú đơn hàng (tùy chọn)
                                </label>
                                <textarea
                                    id="notes"
                                    name="notes"
                                    rows="3"
                                    placeholder="Ghi chú về đơn hàng, ví dụ: thời gian hay chỉ dẫn địa điểm giao hàng chi tiết hơn"
                                    class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 resize-vertical"
                                >${notes}</textarea>
                            </div>

                        </form>
                    </div>
                </div>

                <!-- Order Summary -->
                <div class="lg:col-span-1">
                    <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6 sticky top-24">
                        <h2 class="text-lg font-semibold text-gray-900 mb-4">Đơn hàng của bạn</h2>

                        <!-- Cart Items -->
                        <div class="space-y-3 mb-4 max-h-60 overflow-y-auto">
                            <c:forEach items="${cartItems}" var="item">
                                <div class="flex gap-3">
                                    <div class="w-16 h-16 bg-gray-100 rounded flex-shrink-0 overflow-hidden">
                                        <c:if test="${not empty item.imageUrl}">
                                            <img src="${item.imageUrl}" alt="${item.productName}" class="w-full h-full object-cover" />
                                        </c:if>
                                    </div>
                                    <div class="flex-1 min-w-0">
                                        <p class="text-sm font-medium text-gray-900 truncate">${item.productName}</p>
                                        <p class="text-xs text-gray-600">Số lượng: ${item.quantity}</p>
                                        <p class="text-sm font-semibold text-blue-600">
                                            <fmt:formatNumber value="${item.subtotal}" type="number" maxFractionDigits="0" /> đ
                                        </p>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>

                        <div class="border-t border-gray-200 pt-4 space-y-3 mb-6">
                            <div class="flex justify-between text-sm">
                                <span class="text-gray-600">Tạm tính</span>
                                <span class="font-medium text-gray-900">
                                    <fmt:formatNumber value="${cartTotal}" type="number" maxFractionDigits="0" /> đ
                                </span>
                            </div>
                            <div class="flex justify-between text-sm">
                                <span class="text-gray-600">Phí vận chuyển</span>
                                <span class="font-medium text-green-600">Miễn phí</span>
                            </div>
                            <div class="border-t border-gray-200 pt-3 flex justify-between">
                                <span class="text-base font-semibold text-gray-900">Tổng cộng</span>
                                <span class="text-xl font-semibold text-blue-600">
                                    <fmt:formatNumber value="${cartTotal}" type="number" maxFractionDigits="0" /> đ
                                </span>
                            </div>
                        </div>

                        <button
                            type="submit"
                            form="checkoutForm"
                            class="w-full bg-blue-600 text-white px-6 py-3 rounded-md hover:bg-blue-700 transition-colors font-medium"
                        >
                            Đặt hàng
                        </button>

                        <p class="text-xs text-gray-500 text-center mt-4">
                            Bằng việc đặt hàng, bạn đồng ý với Điều khoản sử dụng của chúng tôi
                        </p>
                    </div>
                </div>

            </div>

        </div>
    </main>

    <!-- Footer -->
    <jsp:include page="/components/Footer.jsp" />

</body>
</html>

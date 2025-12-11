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
    <main class="flex-1 flex items-center justify-center py-12">
        <div class="max-w-2xl w-full mx-auto px-4">

            <!-- Success Card -->
            <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-8 text-center">

                <!-- Success Icon -->
                <div class="flex justify-center mb-6">
                    <div class="w-20 h-20 bg-green-100 rounded-full flex items-center justify-center">
                        <svg class="w-10 h-10 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                        </svg>
                    </div>
                </div>

                <!-- Success Message -->
                <h1 class="text-2xl font-semibold text-gray-900 mb-2">Đặt hàng thành công!</h1>

                <c:if test="${not empty successMessage}">
                    <p class="text-base text-gray-600 mb-6">${successMessage}</p>
                </c:if>

                <!-- Order Info -->
                <div class="bg-gray-50 rounded-lg p-6 mb-6 text-left">
                    <h2 class="text-lg font-semibold text-gray-900 mb-4">Thông tin đơn hàng</h2>

                    <div class="space-y-3">
                        <div class="flex justify-between text-sm">
                            <span class="text-gray-600">Mã đơn hàng:</span>
                            <span class="font-medium text-gray-900">#${order.id}</span>
                        </div>
                        <div class="flex justify-between text-sm">
                            <span class="text-gray-600">Ngày đặt hàng:</span>
                            <span class="text-gray-900">
                                ${order.formattedCreatedAt}
                            </span>
                        </div>
                        <div class="flex justify-between text-sm">
                            <span class="text-gray-600">Tổng tiền:</span>
                            <span class="font-semibold text-blue-600">
                                <fmt:formatNumber value="${order.totalAmount}" type="number" maxFractionDigits="0" /> đ
                            </span>
                        </div>
                        <div class="flex justify-between text-sm">
                            <span class="text-gray-600">Trạng thái:</span>
                            <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-yellow-100 text-yellow-800">
                                Chờ xử lý
                            </span>
                        </div>
                    </div>

                    <div class="mt-4 pt-4 border-t border-gray-200">
                        <p class="text-sm text-gray-600 mb-1"><strong>Địa chỉ giao hàng:</strong></p>
                        <p class="text-sm text-gray-900">${order.shippingAddress}</p>
                    </div>

                    <div class="mt-4 pt-4 border-t border-gray-200">
                        <p class="text-sm text-gray-600 mb-1"><strong>Số điện thoại:</strong></p>
                        <p class="text-sm text-gray-900">${order.phone}</p>
                    </div>
                </div>

                <!-- Info Message -->
                <div class="bg-blue-50 border border-blue-200 rounded-md p-4 mb-6">
                    <div class="flex items-start gap-3">
                        <svg class="w-5 h-5 text-blue-600 flex-shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                        </svg>
                        <div class="text-left">
                            <p class="text-sm text-blue-800">
                                Chúng tôi đã gửi email xác nhận đơn hàng đến địa chỉ <strong>${sessionScope.user.email}</strong>.
                                Vui lòng kiểm tra email để biết thêm chi tiết về đơn hàng.
                            </p>
                        </div>
                    </div>
                </div>

                <!-- Actions -->
                <div class="flex flex-col sm:flex-row gap-3 justify-center">
                    <a href="${pageContext.request.contextPath}/orders"
                       class="inline-block bg-blue-600 text-white px-6 py-3 rounded-md hover:bg-blue-700 transition-colors font-medium">
                        Xem đơn hàng của tôi
                    </a>
                    <a href="${pageContext.request.contextPath}/products"
                       class="inline-block border border-gray-300 text-gray-700 px-6 py-3 rounded-md hover:bg-gray-50 transition-colors font-medium">
                        Tiếp tục mua sắm
                    </a>
                </div>

            </div>

        </div>
    </main>

    <!-- Footer -->
    <jsp:include page="/components/Footer.jsp" />

</body>
</html>

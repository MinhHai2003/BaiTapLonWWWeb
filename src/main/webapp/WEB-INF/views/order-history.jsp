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

            <h1 class="text-2xl font-semibold text-gray-900 mb-6">Đơn hàng của tôi</h1>

            <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

                <!-- Sidebar Menu -->
                <div class="lg:col-span-1">
                    <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4">
                        <nav class="space-y-1">
                            <a href="${pageContext.request.contextPath}/profile"
                               class="flex items-center gap-3 px-3 py-2 text-sm text-gray-700 hover:bg-gray-50 rounded-md">
                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
                                </svg>
                                Thông tin cá nhân
                            </a>
                            <a href="${pageContext.request.contextPath}/orders"
                               class="flex items-center gap-3 px-3 py-2 text-sm font-medium bg-blue-50 text-blue-600 rounded-md">
                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                                </svg>
                                Đơn hàng của tôi
                            </a>
                        </nav>
                    </div>
                </div>

                <!-- Orders List -->
                <div class="lg:col-span-2">
                    <c:choose>
                        <c:when test="${empty orders}">
                            <!-- Empty State -->
                            <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-12 text-center">
                                <svg class="w-20 h-20 text-gray-400 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
                                </svg>
                                <h2 class="text-lg font-medium text-gray-900 mb-2">Chưa có đơn hàng nào</h2>
                                <p class="text-sm text-gray-600 mb-6">Bạn chưa có đơn hàng nào trong hệ thống</p>
                                <a href="${pageContext.request.contextPath}/products"
                                   class="inline-block bg-blue-600 text-white px-6 py-3 rounded-md hover:bg-blue-700 transition-colors">
                                    Mua sắm ngay
                                </a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <!-- Orders -->
                            <div class="space-y-4">
                                <c:forEach items="${orders}" var="order">
                                    <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">

                                        <!-- Order Header -->
                                        <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between mb-4 pb-4 border-b border-gray-200">
                                            <div>
                                                <h3 class="text-base font-semibold text-gray-900">
                                                    Đơn hàng #${order.id}
                                                </h3>
                                                <p class="text-sm text-gray-600 mt-1">
                                                    ${order.formattedCreatedAt}
                                                </p>
                                            </div>

                                            <!-- Status Badge -->
                                            <div class="mt-3 sm:mt-0">
                                                <c:choose>
                                                    <c:when test="${order.status == 'pending'}">
                                                        <span class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-yellow-100 text-yellow-800">
                                                            Chờ xử lý
                                                        </span>
                                                    </c:when>
                                                    <c:when test="${order.status == 'processing'}">
                                                        <span class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-blue-100 text-blue-800">
                                                            Đang xử lý
                                                        </span>
                                                    </c:when>
                                                    <c:when test="${order.status == 'completed'}">
                                                        <span class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-green-100 text-green-800">
                                                            Hoàn thành
                                                        </span>
                                                    </c:when>
                                                    <c:when test="${order.status == 'cancelled'}">
                                                        <span class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-red-100 text-red-800">
                                                            Đã hủy
                                                        </span>
                                                    </c:when>
                                                </c:choose>
                                            </div>
                                        </div>

                                        <!-- Order Info -->
                                        <div class="space-y-2 mb-4">
                                            <div class="flex justify-between text-sm">
                                                <span class="text-gray-600">Tổng tiền:</span>
                                                <span class="font-semibold text-gray-900">
                                                    <fmt:formatNumber value="${order.totalAmount}" type="number" maxFractionDigits="0" /> đ
                                                </span>
                                            </div>
                                            <div class="flex justify-between text-sm">
                                                <span class="text-gray-600">Địa chỉ giao hàng:</span>
                                                <span class="text-gray-900 text-right max-w-xs">${order.shippingAddress}</span>
                                            </div>
                                        </div>

                                        <!-- Action Button -->
                                        <div class="pt-4 border-t border-gray-200">
                                            <a href="${pageContext.request.contextPath}/orders?id=${order.id}"
                                               class="inline-block text-blue-600 hover:text-blue-700 text-sm font-medium">
                                                Xem chi tiết
                                            </a>
                                        </div>

                                    </div>
                                </c:forEach>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

            </div>

        </div>
    </main>

    <!-- Footer -->
    <jsp:include page="/components/Footer.jsp" />

</body>
</html>

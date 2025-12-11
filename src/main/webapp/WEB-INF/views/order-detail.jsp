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

            <!-- Breadcrumb -->
            <nav class="mb-6">
                <ol class="flex items-center gap-2 text-sm">
                    <li><a href="${pageContext.request.contextPath}/" class="text-gray-500 hover:text-blue-600">Trang chủ</a></li>
                    <li><span class="text-gray-400">/</span></li>
                    <li><a href="${pageContext.request.contextPath}/orders" class="text-gray-500 hover:text-blue-600">Đơn hàng của tôi</a></li>
                    <li><span class="text-gray-400">/</span></li>
                    <li><span class="text-gray-900">Đơn hàng #${order.id}</span></li>
                </ol>
            </nav>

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

                <!-- Order Detail -->
                <div class="lg:col-span-2">

                    <!-- Order Header -->
                    <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6 mb-6">
                        <div class="flex flex-col sm:flex-row sm:items-center sm:justify-between mb-4">
                            <div>
                                <h1 class="text-2xl font-semibold text-gray-900">Đơn hàng #${order.id}</h1>
                                <p class="text-sm text-gray-600 mt-1">
                                    Đặt ngày ${order.formattedCreatedAt}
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
                    </div>

                    <!-- Shipping Info -->
                    <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6 mb-6">
                        <h2 class="text-lg font-semibold text-gray-900 mb-4 flex items-center gap-2">
                            <svg class="w-5 h-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z" />
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z" />
                            </svg>
                            Thông tin giao hàng
                        </h2>
                        <dl class="space-y-2">
                            <div>
                                <dt class="text-sm text-gray-600">Người nhận:</dt>
                                <dd class="text-sm font-medium text-gray-900">${order.userName}</dd>
                            </div>
                            <div>
                                <dt class="text-sm text-gray-600">Số điện thoại:</dt>
                                <dd class="text-sm font-medium text-gray-900">${order.phone}</dd>
                            </div>
                            <div>
                                <dt class="text-sm text-gray-600">Địa chỉ:</dt>
                                <dd class="text-sm font-medium text-gray-900">${order.shippingAddress}</dd>
                            </div>
                        </dl>
                    </div>

                    <!-- Order Items -->
                    <div class="bg-white rounded-lg shadow-sm border border-gray-200 mb-6">
                        <div class="px-6 py-4 border-b border-gray-200">
                            <h2 class="text-lg font-semibold text-gray-900 flex items-center gap-2">
                                <svg class="w-5 h-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 11V7a4 4 0 00-8 0v4M5 9h14l1 12H4L5 9z" />
                                </svg>
                                Sản phẩm đã đặt
                            </h2>
                        </div>

                        <div class="divide-y divide-gray-200">
                            <c:forEach var="item" items="${order.orderItems}">
                                <div class="p-6 flex items-center gap-4">
                                    <div class="flex-1">
                                        <h3 class="text-base font-medium text-gray-900 mb-1">${item.productName}</h3>
                                        <p class="text-sm text-gray-600">
                                            Đơn giá: <span class="font-medium"><fmt:formatNumber value="${item.price}" type="number" maxFractionDigits="0" /> đ</span>
                                        </p>
                                        <p class="text-sm text-gray-600">
                                            Số lượng: <span class="font-medium">${item.quantity}</span>
                                        </p>
                                    </div>
                                    <div class="text-right">
                                        <p class="text-base font-semibold text-gray-900">
                                            <fmt:formatNumber value="${item.price * item.quantity}" type="number" maxFractionDigits="0" /> đ
                                        </p>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>

                        <!-- Order Total -->
                        <div class="bg-gray-50 px-6 py-4 border-t border-gray-200">
                            <div class="flex items-center justify-between">
                                <span class="text-base font-semibold text-gray-900">Tổng cộng:</span>
                                <span class="text-xl font-semibold text-blue-600">
                                    <fmt:formatNumber value="${order.totalAmount}" type="number" maxFractionDigits="0" /> đ
                                </span>
                            </div>
                        </div>
                    </div>

                    <!-- Back Button -->
                    <div>
                        <a href="${pageContext.request.contextPath}/orders"
                           class="inline-flex items-center gap-2 text-blue-600 hover:text-blue-700 font-medium">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18" />
                            </svg>
                            Quay lại danh sách đơn hàng
                        </a>
                    </div>

                </div>

            </div>

        </div>
    </main>

    <!-- Footer -->
    <jsp:include page="/components/Footer.jsp" />

</body>
</html>

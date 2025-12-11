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

            <h1 class="text-2xl font-semibold text-gray-900 mb-6">Giỏ hàng của bạn</h1>

            <c:choose>
                <c:when test="${empty cartItems}">
                    <!-- Empty Cart -->
                    <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-12 text-center">
                        <svg class="w-24 h-24 text-gray-400 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
                        </svg>
                        <h2 class="text-xl font-medium text-gray-900 mb-2">Giỏ hàng trống</h2>
                        <p class="text-sm text-gray-600 mb-6">Bạn chưa có sản phẩm nào trong giỏ hàng</p>
                        <a href="${pageContext.request.contextPath}/products"
                           class="inline-block bg-blue-600 text-white px-6 py-3 rounded-md hover:bg-blue-700 transition-colors">
                            Tiếp tục mua sắm
                        </a>
                    </div>
                </c:when>
                <c:otherwise>
                    <!-- Cart Items -->
                    <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">

                        <!-- Cart Items List -->
                        <div class="lg:col-span-2">
                            <div class="bg-white rounded-lg shadow-sm border border-gray-200">
                                <c:forEach items="${cartItems}" var="item" varStatus="status">
                                    <div class="p-4 ${!status.last ? 'border-b border-gray-200' : ''}">
                                        <div class="flex gap-4">
                                            <!-- Product Image -->
                                            <div class="w-24 h-24 bg-gray-100 rounded-md overflow-hidden flex-shrink-0">
                                                <c:choose>
                                                    <c:when test="${not empty item.imageUrl}">
                                                        <img src="${item.imageUrl}" alt="${item.productName}" class="w-full h-full object-cover" />
                                                    </c:when>
                                                    <c:otherwise>
                                                        <div class="w-full h-full flex items-center justify-center">
                                                            <svg class="w-8 h-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
                                                            </svg>
                                                        </div>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>

                                            <!-- Product Info -->
                                            <div class="flex-1 min-w-0">
                                                <h3 class="text-base font-medium text-gray-900 mb-1">${item.productName}</h3>
                                                <p class="text-lg font-semibold text-blue-600">
                                                    <fmt:formatNumber value="${item.price}" type="number" maxFractionDigits="0" /> đ
                                                </p>

                                                <div class="flex items-center gap-4 mt-3">
                                                    <!-- Quantity Control -->
                                                    <div class="flex items-center border border-gray-300 rounded-md">
                                                        <button type="button" onclick="updateQuantity(${item.productId}, ${item.quantity - 1})"
                                                                class="px-2 py-1 text-gray-600 hover:bg-gray-50">
                                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 12H4" />
                                                            </svg>
                                                        </button>
                                                        <span class="px-4 py-1 border-x border-gray-300">${item.quantity}</span>
                                                        <button type="button" onclick="updateQuantity(${item.productId}, ${item.quantity + 1})"
                                                                class="px-2 py-1 text-gray-600 hover:bg-gray-50">
                                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
                                                            </svg>
                                                        </button>
                                                    </div>

                                                    <!-- Remove Button -->
                                                    <button type="button" onclick="removeItem(${item.productId})"
                                                            class="text-red-600 hover:text-red-700 text-sm font-medium">
                                                        Xóa
                                                    </button>
                                                </div>
                                            </div>

                                            <!-- Subtotal -->
                                            <div class="text-right">
                                                <p class="text-lg font-semibold text-gray-900">
                                                    <fmt:formatNumber value="${item.subtotal}" type="number" maxFractionDigits="0" /> đ
                                                </p>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </div>

                        <!-- Order Summary -->
                        <div class="lg:col-span-1">
                            <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6 sticky top-24">
                                <h2 class="text-lg font-semibold text-gray-900 mb-4">Tổng đơn hàng</h2>

                                <div class="space-y-3 mb-6">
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

                                <a href="${pageContext.request.contextPath}/checkout"
                                   class="w-full block text-center bg-blue-600 text-white px-6 py-3 rounded-md hover:bg-blue-700 transition-colors mb-3">
                                    Tiến hành thanh toán
                                </a>

                                <a href="${pageContext.request.contextPath}/products"
                                   class="w-full block text-center border border-gray-300 text-gray-700 px-6 py-3 rounded-md hover:bg-gray-50 transition-colors">
                                    Tiếp tục mua sắm
                                </a>
                            </div>
                        </div>

                    </div>
                </c:otherwise>
            </c:choose>

        </div>
    </main>

    <!-- Footer -->
    <jsp:include page="/components/Footer.jsp" />

    <script>
        function updateQuantity(productId, newQuantity) {
            fetch('${pageContext.request.contextPath}/cart', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: 'action=update&productId=' + productId + '&quantity=' + newQuantity
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    window.location.reload();
                } else {
                    alert(data.message || 'Có lỗi xảy ra!');
                }
            })
            .catch(error => {
                console.error('Error:', error);
                alert('Có lỗi xảy ra, vui lòng thử lại!');
            });
        }

        function removeItem(productId) {
            if (confirm('Bạn có chắc muốn xóa sản phẩm này khỏi giỏ hàng?')) {
                fetch('${pageContext.request.contextPath}/cart', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: 'action=remove&productId=' + productId
                })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        window.location.reload();
                    } else {
                        alert(data.message || 'Có lỗi xảy ra!');
                    }
                })
                .catch(error => {
                    console.error('Error:', error);
                    alert('Có lỗi xảy ra, vui lòng thử lại!');
                });
            }
        }
    </script>

</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%--
    CartItem Component
    Sử dụng: <jsp:include page="/components/CartItem.jsp" />
    Yêu cầu: Truyền object 'cartItem' vào request scope
--%>

<div class="bg-white rounded-lg border border-gray-200 p-4 hover:shadow-sm transition-shadow">
    <div class="flex gap-4">

        <!-- Product Image -->
        <div class="flex-shrink-0">
            <c:choose>
                <c:when test="${not empty cartItem.product.imageUrl}">
                    <img
                        src="${cartItem.product.imageUrl}"
                        alt="${cartItem.product.name}"
                        class="w-20 h-20 object-cover rounded-md"
                    />
                </c:when>
                <c:otherwise>
                    <div class="w-20 h-20 bg-gray-200 rounded-md flex items-center justify-center">
                        <svg class="w-8 h-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
                        </svg>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>

        <!-- Product Info -->
        <div class="flex-1 min-w-0">
            <div class="flex items-start justify-between gap-4">
                <div class="flex-1">
                    <!-- Product Name -->
                    <h3 class="text-base font-medium text-gray-900 mb-1">
                        <a href="${pageContext.request.contextPath}/products/${cartItem.product.id}"
                           class="hover:text-blue-600 transition-colors">
                            ${cartItem.product.name}
                        </a>
                    </h3>

                    <!-- Category -->
                    <c:if test="${not empty cartItem.product.categoryName}">
                        <p class="text-sm text-gray-500 mb-2">${cartItem.product.categoryName}</p>
                    </c:if>

                    <!-- Price per unit -->
                    <p class="text-sm text-gray-600">
                        Đơn giá:
                        <span class="font-medium text-blue-600">
                            <fmt:formatNumber value="${cartItem.product.price}" type="number" maxFractionDigits="0" /> đ
                        </span>
                    </p>
                </div>

                <!-- Remove Button (Desktop) -->
                <button
                    onclick="removeFromCart(${cartItem.product.id})"
                    class="hidden sm:block text-gray-400 hover:text-red-600 transition-colors"
                    title="Xóa khỏi giỏ hàng"
                >
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                    </svg>
                </button>
            </div>

            <!-- Quantity Controls & Total -->
            <div class="flex items-center justify-between mt-3">
                <!-- Quantity Controls -->
                <div class="flex items-center gap-2">
                    <button
                        onclick="updateQuantity(${cartItem.product.id}, ${cartItem.quantity - 1})"
                        class="w-8 h-8 flex items-center justify-center border border-gray-300 rounded-md hover:bg-gray-50 transition-colors"
                        ${cartItem.quantity <= 1 ? 'disabled' : ''}
                    >
                        <svg class="w-4 h-4 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 12H4" />
                        </svg>
                    </button>

                    <input
                        type="number"
                        value="${cartItem.quantity}"
                        min="1"
                        max="${cartItem.product.stockQuantity}"
                        onchange="updateQuantity(${cartItem.product.id}, this.value)"
                        class="w-16 text-center border border-gray-300 rounded-md py-1 text-sm focus:outline-none focus:ring-2 focus:ring-blue-500"
                    />

                    <button
                        onclick="updateQuantity(${cartItem.product.id}, ${cartItem.quantity + 1})"
                        class="w-8 h-8 flex items-center justify-center border border-gray-300 rounded-md hover:bg-gray-50 transition-colors"
                        ${cartItem.quantity >= cartItem.product.stockQuantity ? 'disabled' : ''}
                    >
                        <svg class="w-4 h-4 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
                        </svg>
                    </button>
                </div>

                <!-- Subtotal -->
                <div class="text-right">
                    <p class="text-sm text-gray-500">Tổng</p>
                    <p class="text-lg font-semibold text-gray-900">
                        <fmt:formatNumber value="${cartItem.product.price * cartItem.quantity}" type="number" maxFractionDigits="0" /> đ
                    </p>
                </div>
            </div>

            <!-- Stock Warning -->
            <c:if test="${cartItem.product.stockQuantity <= 10}">
                <div class="mt-2">
                    <p class="text-xs text-yellow-600">
                        Chỉ còn ${cartItem.product.stockQuantity} sản phẩm trong kho
                    </p>
                </div>
            </c:if>

            <!-- Remove Button (Mobile) -->
            <button
                onclick="removeFromCart(${cartItem.product.id})"
                class="sm:hidden mt-3 text-sm text-red-600 hover:text-red-700 flex items-center gap-1"
            >
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16" />
                </svg>
                Xóa khỏi giỏ hàng
            </button>
        </div>
    </div>
</div>

<script>
    function updateQuantity(productId, newQuantity) {
        const quantity = parseInt(newQuantity);

        if (quantity < 1) {
            if (confirm('Bạn có muốn xóa sản phẩm này khỏi giỏ hàng?')) {
                removeFromCart(productId);
            }
            return;
        }

        fetch('${pageContext.request.contextPath}/cart/update', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: 'productId=' + productId + '&quantity=' + quantity
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                // Reload page to update totals
                location.reload();
            } else {
                if (typeof showNotification === 'function') {
                    showNotification(data.message || 'Có lỗi xảy ra', 'error');
                }
            }
        })
        .catch(error => {
            console.error('Error:', error);
            if (typeof showNotification === 'function') {
                showNotification('Có lỗi xảy ra, vui lòng thử lại', 'error');
            }
        });
    }

    function removeFromCart(productId) {
        if (!confirm('Bạn có chắc chắn muốn xóa sản phẩm này khỏi giỏ hàng?')) {
            return;
        }

        fetch('${pageContext.request.contextPath}/cart/remove', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: 'productId=' + productId
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                // Reload page
                location.reload();
            } else {
                if (typeof showNotification === 'function') {
                    showNotification(data.message || 'Có lỗi xảy ra', 'error');
                }
            }
        })
        .catch(error => {
            console.error('Error:', error);
            if (typeof showNotification === 'function') {
                showNotification('Có lỗi xảy ra, vui lòng thử lại', 'error');
            }
        });
    }
</script>

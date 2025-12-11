<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<%--
    ProductCard Component
    Sử dụng: <jsp:include page="/components/ProductCard.jsp" />
    Yêu cầu: Truyền object 'product' vào request scope
--%>

<div class="bg-white rounded-lg shadow-sm border border-gray-200 overflow-hidden hover:shadow-md transition-shadow group">

    <!-- Product Image -->
    <div class="relative aspect-square overflow-hidden bg-gray-100">
        <c:choose>
            <c:when test="${not empty product.imageUrl}">
                <img
                    src="${product.imageUrl}"
                    alt="${product.name}"
                    class="w-full h-full object-cover group-hover:scale-105 transition-transform duration-300"
                    onerror="this.onerror=null; this.style.display='none'; this.nextElementSibling.style.display='flex';"
                />
                <div class="w-full h-full items-center justify-center bg-gray-200" style="display:none;">
                    <svg class="w-16 h-16 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
                    </svg>
                </div>
            </c:when>
            <c:otherwise>
                <div class="w-full h-full flex items-center justify-center bg-gray-200">
                    <svg class="w-16 h-16 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
                    </svg>
                </div>
            </c:otherwise>
        </c:choose>

        <!-- Stock Badge -->
        <c:if test="${product.stockQuantity <= 0}">
            <div class="absolute top-2 right-2">
                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-red-100 text-red-800">
                    Hết hàng
                </span>
            </div>
        </c:if>
        <c:if test="${product.stockQuantity > 0 && product.stockQuantity <= 10}">
            <div class="absolute top-2 right-2">
                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-yellow-100 text-yellow-800">
                    Sắp hết
                </span>
            </div>
        </c:if>
    </div>

    <!-- Product Info -->
    <div class="p-4">

        <!-- Category -->
        <c:if test="${not empty product.categoryName}">
            <p class="text-xs text-gray-500 mb-1">${product.categoryName}</p>
        </c:if>

        <!-- Product Name -->
        <h3 class="text-base font-medium text-gray-900 mb-2 line-clamp-2 min-h-[3rem]">
            <a href="${pageContext.request.contextPath}/product/${product.id}"
               class="hover:text-blue-600 transition-colors">
                ${product.name}
            </a>
        </h3>

        <!-- Product Description (Optional) -->
        <c:if test="${not empty product.description}">
            <p class="text-sm text-gray-600 mb-3 line-clamp-2">
                ${product.description}
            </p>
        </c:if>

        <!-- Price & Action -->
        <div class="flex items-center justify-between mt-4">
            <!-- Price -->
            <div>
                <span class="text-lg font-semibold text-blue-600">
                    <fmt:formatNumber value="${product.price}" type="number" maxFractionDigits="0" /> đ
                </span>
            </div>

            <!-- Add to Cart Button -->
            <c:choose>
                <c:when test="${product.stockQuantity > 0}">
                    <button
                        onclick="addToCart(${product.id})"
                        class="bg-blue-600 text-white px-4 py-2 rounded-md hover:bg-blue-700 transition-colors flex items-center gap-2 text-sm"
                    >
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
                        </svg>
                        <span class="hidden sm:inline">Thêm</span>
                    </button>
                </c:when>
                <c:otherwise>
                    <button
                        disabled
                        class="bg-gray-300 text-gray-500 px-4 py-2 rounded-md cursor-not-allowed text-sm"
                    >
                        Hết hàng
                    </button>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<script>
    function addToCart(productId) {
        fetch('${pageContext.request.contextPath}/cart', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            },
            body: 'action=add&productId=' + productId + '&quantity=1'
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                // Update cart badge in header
                updateCartBadge(data.cartItemCount);

                // Show success notification
                showNotification('Đã thêm sản phẩm vào giỏ hàng!', 'success');
            } else {
                showNotification(data.message || 'Có lỗi xảy ra', 'error');
            }
        })
        .catch(error => {
            console.error('Error:', error);
            showNotification('Có lỗi xảy ra, vui lòng thử lại', 'error');
        });
    }

    function updateCartBadge(count) {
        // Find cart badge in header
        const cartLink = document.querySelector('a[href*="/cart"]');
        if (!cartLink) return;

        let badge = cartLink.querySelector('span.absolute');

        if (count > 0) {
            if (!badge) {
                // Create badge if it doesn't exist
                badge = document.createElement('span');
                badge.className = 'absolute -top-1 -right-1 bg-blue-600 text-white text-xs font-medium rounded-full w-5 h-5 flex items-center justify-center';
                cartLink.appendChild(badge);
            }
            badge.textContent = count;
        } else if (badge) {
            // Remove badge if count is 0
            badge.remove();
        }
    }

    function showNotification(message, type) {
        if (!type) type = 'success';

        // Remove existing notifications
        const existing = document.querySelectorAll('.notification-toast');
        existing.forEach(n => n.remove());

        // Create notification element
        const notification = document.createElement('div');
        notification.className = 'notification-toast fixed top-20 right-4 z-50 max-w-sm w-full bg-white rounded-lg shadow-lg border-l-4 p-4 transform transition-all duration-300 translate-x-0';

        if (type === 'success') {
            notification.classList.add('border-green-500');
        } else {
            notification.classList.add('border-red-500');
        }

        // Create icon
        const iconDiv = document.createElement('div');
        iconDiv.className = 'flex-shrink-0';
        if (type === 'success') {
            iconDiv.innerHTML = '<svg class="w-6 h-6 text-green-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>';
        } else {
            iconDiv.innerHTML = '<svg class="w-6 h-6 text-red-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 14l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2m7-2a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>';
        }

        // Create message
        const messageDiv = document.createElement('div');
        messageDiv.className = 'flex-1';
        const messagePara = document.createElement('p');
        messagePara.className = 'text-sm font-medium text-gray-900';
        messagePara.textContent = message;
        messageDiv.appendChild(messagePara);

        // Create close button
        const closeBtn = document.createElement('button');
        closeBtn.className = 'flex-shrink-0 text-gray-400 hover:text-gray-600';
        closeBtn.onclick = function() { notification.remove(); };
        closeBtn.innerHTML = '<svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path></svg>';

        // Assemble
        const container = document.createElement('div');
        container.className = 'flex items-center gap-3';
        container.appendChild(iconDiv);
        container.appendChild(messageDiv);
        container.appendChild(closeBtn);
        notification.appendChild(container);

        document.body.appendChild(notification);

        // Auto remove after 3 seconds
        setTimeout(function() {
            notification.style.transform = 'translateX(150%)';
            setTimeout(function() { notification.remove(); }, 300);
        }, 3000);
    }
</script>

<style>
    /* Line clamp utility for limiting text lines */
    .line-clamp-2 {
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
</style>

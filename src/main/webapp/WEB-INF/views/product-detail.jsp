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
                    <li><a href="${pageContext.request.contextPath}/products" class="text-gray-500 hover:text-blue-600">Sản phẩm</a></li>
                    <li><span class="text-gray-400">/</span></li>
                    <li><span class="text-gray-900">${product.name}</span></li>
                </ol>
            </nav>

            <!-- Product Detail -->
            <div class="bg-white rounded-lg shadow-md border border-gray-200 p-6 mb-8 hover:shadow-lg transition-shadow">
                <div class="grid grid-cols-1 lg:grid-cols-2 gap-8">

                    <!-- Product Image -->
                    <div class="aspect-square bg-gradient-to-br from-gray-50 to-gray-100 rounded-lg overflow-hidden relative group">
                        <c:choose>
                            <c:when test="${not empty product.imageUrl}">
                                <img src="${product.imageUrl}"
                                     alt="${product.name}"
                                     class="w-full h-full object-cover transition-transform duration-500 group-hover:scale-110"
                                     onerror="this.onerror=null; this.style.display='none'; this.nextElementSibling.style.display='flex';" />
                                <div class="w-full h-full items-center justify-center" style="display:none;">
                                    <svg class="w-32 h-32 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
                                    </svg>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="w-full h-full flex items-center justify-center">
                                    <svg class="w-32 h-32 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
                                    </svg>
                                </div>
                            </c:otherwise>
                        </c:choose>

                        <!-- Decorative Corner Badge -->
                        <c:if test="${product.stockQuantity > 50}">
                            <div class="absolute top-4 right-4 bg-gradient-to-r from-yellow-400 to-yellow-500 text-white px-3 py-1 rounded-full text-xs font-semibold shadow-lg flex items-center gap-1">
                                <svg class="w-3 h-3" fill="currentColor" viewBox="0 0 20 20">
                                    <path d="M9.049 2.927c.3-.921 1.603-.921 1.902 0l1.07 3.292a1 1 0 00.95.69h3.462c.969 0 1.371 1.24.588 1.81l-2.8 2.034a1 1 0 00-.364 1.118l1.07 3.292c.3.921-.755 1.688-1.54 1.118l-2.8-2.034a1 1 0 00-1.175 0l-2.8 2.034c-.784.57-1.838-.197-1.539-1.118l1.07-3.292a1 1 0 00-.364-1.118L2.98 8.72c-.783-.57-.38-1.81.588-1.81h3.461a1 1 0 00.951-.69l1.07-3.292z"/>
                                </svg>
                                HOT
                            </div>
                        </c:if>
                    </div>

                    <!-- Product Info -->
                    <div>
                        <!-- Category Badge -->
                        <div class="mb-3">
                            <span class="inline-flex items-center px-2.5 py-0.5 rounded-md text-xs font-medium bg-blue-50 text-blue-700 border border-blue-200">
                                ${product.categoryName}
                            </span>
                        </div>

                        <h1 class="text-2xl font-semibold text-gray-900 mb-4">${product.name}</h1>

                        <!-- Price & Stock -->
                        <div class="flex items-center gap-4 mb-6 pb-6 border-b border-gray-200">
                            <span class="text-3xl font-semibold text-blue-600">
                                <fmt:formatNumber value="${product.price}" type="number" maxFractionDigits="0" /> đ
                            </span>
                            <c:choose>
                                <c:when test="${product.stockQuantity > 10}">
                                    <span class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-green-100 text-green-800">
                                        <svg class="w-4 h-4 mr-1.5" fill="currentColor" viewBox="0 0 20 20">
                                            <path fill-rule="evenodd" d="M10 18a8 8 0 100-16 8 8 0 000 16zm3.707-9.293a1 1 0 00-1.414-1.414L9 10.586 7.707 9.293a1 1 0 00-1.414 1.414l2 2a1 1 0 001.414 0l4-4z" clip-rule="evenodd"/>
                                        </svg>
                                        Còn hàng
                                    </span>
                                </c:when>
                                <c:when test="${product.stockQuantity > 0}">
                                    <span class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-yellow-100 text-yellow-800">
                                        Chỉ còn ${product.stockQuantity} sản phẩm
                                    </span>
                                </c:when>
                                <c:otherwise>
                                    <span class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium bg-red-100 text-red-800">
                                        Hết hàng
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <!-- Product Features -->
                        <div class="mb-6 pb-6 border-b border-gray-200">
                            <div class="grid grid-cols-1 gap-3">
                                <div class="flex items-center gap-3">
                                    <div class="flex-shrink-0 w-10 h-10 bg-blue-50 rounded-lg flex items-center justify-center">
                                        <svg class="w-5 h-5 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"/>
                                        </svg>
                                    </div>
                                    <div>
                                        <p class="text-sm font-medium text-gray-900">Chất lượng cao</p>
                                        <p class="text-xs text-gray-500">Sản phẩm chính hãng, đảm bảo nguồn gốc</p>
                                    </div>
                                </div>
                                <div class="flex items-center gap-3">
                                    <div class="flex-shrink-0 w-10 h-10 bg-green-50 rounded-lg flex items-center justify-center">
                                        <svg class="w-5 h-5 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4"/>
                                        </svg>
                                    </div>
                                    <div>
                                        <p class="text-sm font-medium text-gray-900">Giao hàng nhanh</p>
                                        <p class="text-xs text-gray-500">Miễn phí vận chuyển cho đơn từ 500.000đ</p>
                                    </div>
                                </div>
                                <div class="flex items-center gap-3">
                                    <div class="flex-shrink-0 w-10 h-10 bg-yellow-50 rounded-lg flex items-center justify-center">
                                        <svg class="w-5 h-5 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"/>
                                        </svg>
                                    </div>
                                    <div>
                                        <p class="text-sm font-medium text-gray-900">Hỗ trợ 24/7</p>
                                        <p class="text-xs text-gray-500">Tư vấn miễn phí mọi lúc, mọi nơi</p>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Description -->
                        <c:if test="${not empty product.description}">
                            <div class="mb-6">
                                <h2 class="text-base font-medium text-gray-900 mb-3 flex items-center gap-2">
                                    <svg class="w-5 h-5 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/>
                                    </svg>
                                    Mô tả sản phẩm
                                </h2>
                                <p class="text-sm text-gray-600 leading-relaxed">${product.description}</p>
                            </div>
                        </c:if>

                        <!-- Quantity Selector & Add to Cart -->
                        <c:if test="${product.stockQuantity > 0}">
                            <div class="border-t border-gray-200 pt-6">
                                <form id="addToCartForm" class="flex flex-col sm:flex-row gap-4">
                                    <div class="flex items-center">
                                        <label for="quantity" class="text-sm font-medium text-gray-900 mr-3">Số lượng:</label>
                                        <div class="flex items-center border border-gray-300 rounded-md">
                                            <button type="button" onclick="decreaseQuantity()"
                                                    class="px-3 py-2 text-gray-600 hover:bg-gray-50">
                                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 12H4" />
                                                </svg>
                                            </button>
                                            <input type="number" id="quantity" name="quantity" value="1" min="1" max="${product.stockQuantity}"
                                                   class="w-16 px-2 py-2 text-center border-x border-gray-300 focus:outline-none" />
                                            <button type="button" onclick="increaseQuantity()"
                                                    class="px-3 py-2 text-gray-600 hover:bg-gray-50">
                                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
                                                </svg>
                                            </button>
                                        </div>
                                    </div>

                                    <button type="button" onclick="addToCartFromDetail()"
                                            class="flex-1 bg-blue-600 text-white px-6 py-3 rounded-md hover:bg-blue-700 transition-colors flex items-center justify-center gap-2">
                                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
                                        </svg>
                                        <span>Thêm vào giỏ hàng</span>
                                    </button>
                                </form>
                            </div>
                        </c:if>
                    </div>

                </div>
            </div>

            <!-- Trust Badges -->
            <div class="bg-gradient-to-r from-blue-50 to-blue-100 rounded-lg border border-blue-200 p-6 mb-8">
                <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                    <div class="flex items-center gap-4">
                        <div class="flex-shrink-0 w-12 h-12 bg-white rounded-full flex items-center justify-center shadow-sm">
                            <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"/>
                            </svg>
                        </div>
                        <div>
                            <p class="text-sm font-semibold text-gray-900">Cam kết chính hãng</p>
                            <p class="text-xs text-gray-600">100% sản phẩm chất lượng</p>
                        </div>
                    </div>
                    <div class="flex items-center gap-4">
                        <div class="flex-shrink-0 w-12 h-12 bg-white rounded-full flex items-center justify-center shadow-sm">
                            <svg class="w-6 h-6 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 10h10a8 8 0 018 8v2M3 10l6 6m-6-6l6-6"/>
                            </svg>
                        </div>
                        <div>
                            <p class="text-sm font-semibold text-gray-900">Đổi trả dễ dàng</p>
                            <p class="text-xs text-gray-600">Trong vòng 7 ngày</p>
                        </div>
                    </div>
                    <div class="flex items-center gap-4">
                        <div class="flex-shrink-0 w-12 h-12 bg-white rounded-full flex items-center justify-center shadow-sm">
                            <svg class="w-6 h-6 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                            </svg>
                        </div>
                        <div>
                            <p class="text-sm font-semibold text-gray-900">Thanh toán an toàn</p>
                            <p class="text-xs text-gray-600">Bảo mật thông tin</p>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Related Products -->
            <c:if test="${not empty relatedProducts}">
                <section class="mb-8">
                    <div class="flex items-center justify-between mb-6">
                        <div>
                            <h2 class="text-xl font-semibold text-gray-900 flex items-center gap-2">
                                <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 7h.01M7 3h5c.512 0 1.024.195 1.414.586l7 7a2 2 0 010 2.828l-7 7a2 2 0 01-2.828 0l-7-7A1.994 1.994 0 013 12V7a4 4 0 014-4z"/>
                                </svg>
                                Sản phẩm liên quan
                            </h2>
                            <p class="text-sm text-gray-500 mt-1">Những sản phẩm bạn có thể quan tâm</p>
                        </div>
                        <a href="${pageContext.request.contextPath}/products?categoryId=${product.categoryId}"
                           class="text-sm text-blue-600 hover:text-blue-700 font-medium flex items-center gap-1">
                            Xem tất cả
                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/>
                            </svg>
                        </a>
                    </div>
                    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
                        <c:forEach items="${relatedProducts}" var="relatedProduct">
                            <c:set var="product" value="${relatedProduct}" scope="request" />
                            <jsp:include page="/components/ProductCard.jsp" />
                        </c:forEach>
                    </div>
                </section>
            </c:if>

        </div>
    </main>

    <!-- Footer -->
    <jsp:include page="/components/Footer.jsp" />

    <script>
        const maxQuantity = ${product.stockQuantity};

        function increaseQuantity() {
            const input = document.getElementById('quantity');
            let value = parseInt(input.value) || 1;
            if (value < maxQuantity) {
                input.value = value + 1;
            }
        }

        function decreaseQuantity() {
            const input = document.getElementById('quantity');
            let value = parseInt(input.value) || 1;
            if (value > 1) {
                input.value = value - 1;
            }
        }

        function addToCartFromDetail() {
            const quantity = document.getElementById('quantity').value;
            const productId = ${product.id};

            fetch('${pageContext.request.contextPath}/cart', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: 'action=add&productId=' + productId + '&quantity=' + quantity
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    // Update cart badge in header
                    updateCartBadge(data.cartItemCount);

                    // Show success notification
                    showNotification('Đã thêm ' + quantity + ' sản phẩm vào giỏ hàng!', 'success');

                    // Reset quantity to 1
                    document.getElementById('quantity').value = 1;
                } else {
                    showNotification(data.message || 'Có lỗi xảy ra!', 'error');
                }
            })
            .catch(error => {
                console.error('Error:', error);
                showNotification('Có lỗi xảy ra, vui lòng thử lại!', 'error');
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

</body>
</html>

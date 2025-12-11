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

        <!-- Hero Section -->
        <section class="bg-white border-b border-gray-200">
            <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-12">
                <div class="text-center">
                    <h1 class="text-4xl font-semibold text-gray-900 mb-4">
                        Chào mừng đến với PawFood
                    </h1>
                    <p class="text-lg text-gray-600 mb-8 max-w-2xl mx-auto">
                        Thức ăn chất lượng cao cho thú cưng của bạn. Chúng tôi cung cấp những sản phẩm dinh dưỡng tốt nhất cho chó và mèo.
                    </p>
                    <a href="${pageContext.request.contextPath}/products"
                       class="inline-flex items-center gap-2 bg-blue-600 text-white px-6 py-3 rounded-md hover:bg-blue-700 transition-colors">
                        <span>Xem sản phẩm</span>
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                        </svg>
                    </a>
                </div>
            </div>
        </section>

        <!-- Categories Section -->
        <c:if test="${not empty categories}">
            <section class="py-12">
                <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
                    <h2 class="text-2xl font-semibold text-gray-900 mb-6">Danh mục sản phẩm</h2>

                    <div class="grid grid-cols-2 md:grid-cols-3 lg:grid-cols-4 gap-4">
                        <c:forEach items="${categories}" var="category">
                            <a href="${pageContext.request.contextPath}/products?categoryId=${category.id}"
                               class="bg-white rounded-lg shadow-sm border border-gray-200 p-6 hover:shadow-md transition-shadow text-center">
                                <h3 class="text-base font-medium text-gray-900">${category.name}</h3>
                                <c:if test="${not empty category.description}">
                                    <p class="text-sm text-gray-600 mt-2">${category.description}</p>
                                </c:if>
                            </a>
                        </c:forEach>
                    </div>
                </div>
            </section>
        </c:if>

        <!-- Featured Products Section -->
        <c:if test="${not empty featuredProducts}">
            <section class="py-12 bg-white">
                <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
                    <div class="flex items-center justify-between mb-6">
                        <h2 class="text-2xl font-semibold text-gray-900">Sản phẩm bán chạy</h2>
                        <a href="${pageContext.request.contextPath}/products"
                           class="text-blue-600 hover:text-blue-700 text-sm font-medium transition-colors">
                            Xem tất cả
                        </a>
                    </div>

                    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
                        <c:forEach items="${featuredProducts}" var="product">
                            <c:set var="product" value="${product}" scope="request" />
                            <jsp:include page="/components/ProductCard.jsp" />
                        </c:forEach>
                    </div>
                </div>
            </section>
        </c:if>

        <!-- Latest Products Section -->
        <c:if test="${not empty latestProducts}">
            <section class="py-12">
                <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
                    <div class="flex items-center justify-between mb-6">
                        <h2 class="text-2xl font-semibold text-gray-900">Sản phẩm mới</h2>
                        <a href="${pageContext.request.contextPath}/products"
                           class="text-blue-600 hover:text-blue-700 text-sm font-medium transition-colors">
                            Xem tất cả
                        </a>
                    </div>

                    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
                        <c:forEach items="${latestProducts}" var="product">
                            <c:set var="product" value="${product}" scope="request" />
                            <jsp:include page="/components/ProductCard.jsp" />
                        </c:forEach>
                    </div>
                </div>
            </section>
        </c:if>

        <!-- Features Section -->
        <section class="py-12 bg-white border-t border-gray-200">
            <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
                <div class="grid grid-cols-1 md:grid-cols-3 gap-8">

                    <!-- Feature 1 -->
                    <div class="text-center">
                        <div class="flex justify-center mb-4">
                            <div class="w-12 h-12 bg-blue-100 rounded-full flex items-center justify-center">
                                <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                                </svg>
                            </div>
                        </div>
                        <h3 class="text-lg font-medium text-gray-900 mb-2">Chất lượng đảm bảo</h3>
                        <p class="text-sm text-gray-600">Sản phẩm được kiểm tra chất lượng nghiêm ngặt</p>
                    </div>

                    <!-- Feature 2 -->
                    <div class="text-center">
                        <div class="flex justify-center mb-4">
                            <div class="w-12 h-12 bg-blue-100 rounded-full flex items-center justify-center">
                                <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
                                </svg>
                            </div>
                        </div>
                        <h3 class="text-lg font-medium text-gray-900 mb-2">Giao hàng nhanh</h3>
                        <p class="text-sm text-gray-600">Giao hàng trong vòng 24-48 giờ</p>
                    </div>

                    <!-- Feature 3 -->
                    <div class="text-center">
                        <div class="flex justify-center mb-4">
                            <div class="w-12 h-12 bg-blue-100 rounded-full flex items-center justify-center">
                                <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18.364 5.636l-3.536 3.536m0 5.656l3.536 3.536M9.172 9.172L5.636 5.636m3.536 9.192l-3.536 3.536M21 12a9 9 0 11-18 0 9 9 0 0118 0zm-5 0a4 4 0 11-8 0 4 4 0 018 0z" />
                                </svg>
                            </div>
                        </div>
                        <h3 class="text-lg font-medium text-gray-900 mb-2">Hỗ trợ 24/7</h3>
                        <p class="text-sm text-gray-600">Luôn sẵn sàng hỗ trợ khách hàng</p>
                    </div>

                </div>
            </div>
        </section>

    </main>

    <!-- Footer -->
    <jsp:include page="/components/Footer.jsp" />

    <!-- Mobile Menu Toggle Script -->
    <script>
        function toggleMobileMenu() {
            const menu = document.getElementById('mobile-menu');
            if (menu) {
                menu.classList.toggle('hidden');
            }
        }
    </script>

</body>
</html>

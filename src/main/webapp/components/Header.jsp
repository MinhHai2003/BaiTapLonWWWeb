<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<header class="bg-white shadow-sm sticky top-0 z-40">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div class="flex items-center justify-between h-16">

            <!-- Logo -->
            <div class="flex items-center">
                <a href="${pageContext.request.contextPath}/" class="text-2xl font-semibold text-blue-600">
                    PawFood
                </a>
            </div>

            <!-- Desktop Navigation -->
            <nav class="hidden lg:flex items-center gap-6">
                <a href="${pageContext.request.contextPath}/"
                   class="text-base text-gray-600 hover:text-blue-600 transition-colors">
                    Trang chủ
                </a>
                <a href="${pageContext.request.contextPath}/products"
                   class="text-base text-gray-600 hover:text-blue-600 transition-colors">
                    Sản phẩm
                </a>
                <a href="${pageContext.request.contextPath}/about"
                   class="text-base text-gray-600 hover:text-blue-600 transition-colors">
                    Giới thiệu
                </a>
                <a href="${pageContext.request.contextPath}/contact"
                   class="text-base text-gray-600 hover:text-blue-600 transition-colors">
                    Liên hệ
                </a>
            </nav>

            <!-- Right Side - Cart & User -->
            <div class="flex items-center gap-4">

                <!-- Search (Desktop) -->
                <div class="hidden lg:block">
                    <form method="GET" action="${pageContext.request.contextPath}/products" class="relative">
                        <input
                            type="text"
                            name="keyword"
                            placeholder="Tìm kiếm sản phẩm..."
                            class="w-64 px-4 py-2 pl-10 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 text-sm"
                        />
                        <button type="submit" class="absolute left-3 top-2.5">
                            <svg class="w-5 h-5 text-gray-400 hover:text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
                            </svg>
                        </button>
                    </form>
                </div>

                <!-- Cart -->
                <a href="${pageContext.request.contextPath}/cart"
                   class="relative p-2 text-gray-600 hover:text-blue-600 transition-colors">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
                    </svg>
                    <!-- Cart Badge -->
                    <c:if test="${not empty cartItemCount && cartItemCount > 0}">
                        <span class="absolute -top-1 -right-1 bg-blue-600 text-white text-xs font-medium rounded-full w-5 h-5 flex items-center justify-center">
                            ${cartItemCount}
                        </span>
                    </c:if>
                </a>

                <!-- User Menu -->
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <!-- Logged In -->
                        <div class="relative">
                            <button onclick="toggleUserMenu()"
                                    class="flex items-center gap-2 text-gray-700 hover:text-blue-600 transition-colors">
                                <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z" />
                                </svg>
                                <span class="hidden lg:inline text-sm">${sessionScope.user.fullName}</span>
                            </button>

                            <!-- Dropdown Menu -->
                            <div id="user-menu"
                                 class="hidden absolute right-0 mt-2 w-48 bg-white border border-gray-200 rounded-md shadow-lg">
                                <div class="py-1">
                                    <a href="${pageContext.request.contextPath}/profile"
                                       class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-50">
                                        Thông tin cá nhân
                                    </a>
                                    <a href="${pageContext.request.contextPath}/orders"
                                       class="block px-4 py-2 text-sm text-gray-700 hover:bg-gray-50">
                                        Đơn hàng của tôi
                                    </a>

                                    <c:if test="${sessionScope.user.role == 'admin'}">
                                        <hr class="my-1 border-gray-200">
                                        <a href="${pageContext.request.contextPath}/admin/dashboard"
                                           class="block px-4 py-2 text-sm text-blue-600 hover:bg-gray-50">
                                            Quản trị hệ thống
                                        </a>
                                    </c:if>

                                    <hr class="my-1 border-gray-200">
                                    <a href="${pageContext.request.contextPath}/logout"
                                       class="block px-4 py-2 text-sm text-red-600 hover:bg-gray-50">
                                        Đăng xuất
                                    </a>
                                </div>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <!-- Not Logged In -->
                        <div class="hidden lg:flex items-center gap-2">
                            <a href="${pageContext.request.contextPath}/login"
                               class="text-sm text-gray-700 hover:text-blue-600 transition-colors">
                                Đăng nhập
                            </a>
                            <span class="text-gray-300">|</span>
                            <a href="${pageContext.request.contextPath}/register"
                               class="text-sm bg-blue-600 text-white px-4 py-2 rounded-md hover:bg-blue-700 transition-colors">
                                Đăng ký
                            </a>
                        </div>
                    </c:otherwise>
                </c:choose>

                <!-- Mobile Menu Button -->
                <button id="mobile-menu-button"
                        onclick="toggleMobileMenu()"
                        class="lg:hidden p-2 text-gray-600 hover:text-blue-600">
                    <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16" />
                    </svg>
                </button>
            </div>
        </div>
    </div>

    <!-- Mobile Menu -->
    <div id="mobile-menu" class="hidden lg:hidden border-t border-gray-200 bg-white">
        <div class="px-4 py-4 space-y-3">

            <!-- Mobile Search -->
            <div class="mb-4">
                <form method="GET" action="${pageContext.request.contextPath}/products" class="relative">
                    <input
                        type="text"
                        name="keyword"
                        placeholder="Tìm kiếm sản phẩm..."
                        class="w-full px-4 py-2 pl-10 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 text-sm"
                    />
                    <button type="submit" class="absolute left-3 top-2.5">
                        <svg class="w-5 h-5 text-gray-400 hover:text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z" />
                        </svg>
                    </button>
                </form>
            </div>

            <!-- Mobile Navigation Links -->
            <a href="${pageContext.request.contextPath}/"
               class="block py-2 text-base text-gray-700 hover:text-blue-600">
                Trang chủ
            </a>
            <a href="${pageContext.request.contextPath}/products"
               class="block py-2 text-base text-gray-700 hover:text-blue-600">
                Sản phẩm
            </a>
            <a href="${pageContext.request.contextPath}/about"
               class="block py-2 text-base text-gray-700 hover:text-blue-600">
                Giới thiệu
            </a>
            <a href="${pageContext.request.contextPath}/contact"
               class="block py-2 text-base text-gray-700 hover:text-blue-600">
                Liên hệ
            </a>

            <c:choose>
                <c:when test="${not empty sessionScope.user}">
                    <hr class="my-2 border-gray-200">
                    <a href="${pageContext.request.contextPath}/profile"
                       class="block py-2 text-base text-gray-700 hover:text-blue-600">
                        Thông tin cá nhân
                    </a>
                    <a href="${pageContext.request.contextPath}/orders"
                       class="block py-2 text-base text-gray-700 hover:text-blue-600">
                        Đơn hàng của tôi
                    </a>
                    <c:if test="${sessionScope.user.role == 'ADMIN'}">
                        <a href="${pageContext.request.contextPath}/admin"
                           class="block py-2 text-base text-blue-600 font-medium">
                            Quản trị hệ thống
                        </a>
                    </c:if>
                    <a href="${pageContext.request.contextPath}/logout"
                       class="block py-2 text-base text-red-600">
                        Đăng xuất
                    </a>
                </c:when>
                <c:otherwise>
                    <hr class="my-2 border-gray-200">
                    <a href="${pageContext.request.contextPath}/login"
                       class="block py-2 text-base text-gray-700 hover:text-blue-600">
                        Đăng nhập
                    </a>
                    <a href="${pageContext.request.contextPath}/register"
                       class="block py-2 text-base bg-blue-600 text-white text-center rounded-md hover:bg-blue-700">
                        Đăng ký
                    </a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</header>

<script>
    // Toggle user dropdown menu
    function toggleUserMenu() {
        const menu = document.getElementById('user-menu');
        if (menu) {
            menu.classList.toggle('hidden');
        }
    }

    // Close user menu when clicking outside
    document.addEventListener('click', function(event) {
        const menu = document.getElementById('user-menu');
        const button = event.target.closest('button');

        if (menu && !menu.contains(event.target) && (!button || button.getAttribute('onclick') !== 'toggleUserMenu()')) {
            menu.classList.add('hidden');
        }
    });
</script>

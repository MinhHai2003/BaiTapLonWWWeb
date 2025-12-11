<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PawFood - Test Page</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">
    <!-- Header -->
    <header class="bg-white shadow-sm border-b border-gray-200">
        <div class="max-w-7xl mx-auto px-4 py-4">
            <div class="flex items-center justify-between">
                <h1 class="text-xl font-semibold text-blue-600">PawFood</h1>
                <nav class="flex items-center gap-6">
                    <a href="#" class="text-sm text-gray-600 hover:text-blue-600 transition-colors">Trang chủ</a>
                    <a href="#" class="text-sm text-gray-600 hover:text-blue-600 transition-colors">Sản phẩm</a>
                    <a href="#" class="text-sm text-gray-600 hover:text-blue-600 transition-colors">Giỏ hàng</a>
                    <a href="#" class="bg-blue-600 text-white px-4 py-2 rounded-md text-sm hover:bg-blue-700 transition-colors">
                        Đăng nhập
                    </a>
                </nav>
            </div>
        </div>
    </header>

    <!-- Main Content -->
    <main class="max-w-7xl mx-auto px-4 py-8">
        <!-- Success Card -->
        <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6 mb-6">
            <div class="flex items-center gap-3 mb-4">
                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800">
                    Thành công
                </span>
                <h2 class="text-2xl font-semibold text-gray-900">
                    Chào mừng đến với PawFood
                </h2>
            </div>

            <p class="text-base text-gray-600 mb-4">
                ${message != null ? message : 'Spring Boot + JSP + Tailwind CSS đã được cấu hình thành công!'}
            </p>

            <div class="bg-gray-50 rounded-md p-4 mb-6">
                <h3 class="text-sm font-semibold text-gray-900 mb-2">Thông tin hệ thống:</h3>
                <ul class="text-sm text-gray-600 space-y-1">
                    <li><span class="font-medium">Thời gian server:</span> ${serverTime}</li>
                    <li><span class="font-medium">Java Version:</span> ${pageContext.servletContext.majorVersion}.${pageContext.servletContext.minorVersion}</li>
                    <li><span class="font-medium">Context Path:</span> ${pageContext.request.contextPath}</li>
                </ul>
            </div>

            <div class="flex items-center gap-4">
                <button onclick="window.location.href='/products'" class="bg-blue-600 text-white px-4 py-2 rounded-md hover:bg-blue-700 transition-colors">
                    Xem sản phẩm
                </button>
                <button onclick="window.location.href='/login'" class="bg-gray-100 text-gray-700 px-4 py-2 rounded-md hover:bg-gray-200 transition-colors">
                    Đăng nhập
                </button>
            </div>
        </div>

        <!-- Features Grid -->
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <!-- Feature 1 -->
            <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
                <h3 class="text-lg font-semibold text-gray-900 mb-2">
                    Quản lý sản phẩm
                </h3>
                <p class="text-sm text-gray-600 mb-4">
                    Quản lý danh sách sản phẩm thức ăn cho chó mèo với đầy đủ thông tin
                </p>
                <span class="text-xs text-blue-600 font-medium">Xem chi tiết →</span>
            </div>

            <!-- Feature 2 -->
            <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
                <h3 class="text-lg font-semibold text-gray-900 mb-2">
                    Giỏ hàng thông minh
                </h3>
                <p class="text-sm text-gray-600 mb-4">
                    Quản lý giỏ hàng với Session, dễ dàng thêm/sửa/xóa sản phẩm
                </p>
                <span class="text-xs text-blue-600 font-medium">Xem chi tiết →</span>
            </div>

            <!-- Feature 3 -->
            <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
                <h3 class="text-lg font-semibold text-gray-900 mb-2">
                    Gửi email tự động
                </h3>
                <p class="text-sm text-gray-600 mb-4">
                    Tự động gửi email xác nhận đăng ký và đặt hàng cho khách hàng
                </p>
                <span class="text-xs text-blue-600 font-medium">Xem chi tiết →</span>
            </div>
        </div>
    </main>

    <!-- Footer -->
    <footer class="bg-white border-t border-gray-200 mt-12">
        <div class="max-w-7xl mx-auto px-4 py-6">
            <p class="text-center text-sm text-gray-600">
                © 2025 PawFood - Cửa hàng thức ăn cho chó mèo
            </p>
        </div>
    </footer>
</body>
</html>

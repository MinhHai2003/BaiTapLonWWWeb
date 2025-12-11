<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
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
    <main class="flex-1 py-12">
        <div class="max-w-md w-full mx-auto px-4">

            <!-- Card -->
            <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-8">

                <!-- Logo & Title -->
                <div class="text-center mb-8">
                    <h1 class="text-2xl font-semibold text-gray-900 mb-2">Đăng ký tài khoản</h1>
                    <p class="text-sm text-gray-600">Tạo tài khoản để bắt đầu mua sắm</p>
                </div>

                <!-- Error Message -->
                <c:if test="${not empty error}">
                    <div class="mb-6 bg-red-50 border border-red-200 rounded-md p-4">
                        <p class="text-sm text-red-800">${error}</p>
                    </div>
                </c:if>

                <!-- Register Form -->
                <form method="POST" action="${pageContext.request.contextPath}/register">

                    <!-- Full Name -->
                    <div class="mb-4">
                        <label for="fullName" class="block text-sm font-medium text-gray-900 mb-2">
                            Họ và tên <span class="text-red-500">*</span>
                        </label>
                        <input
                            type="text"
                            id="fullName"
                            name="fullName"
                            value="${fullName}"
                            required
                            placeholder="Nguyễn Văn A"
                            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                    </div>

                    <!-- Email -->
                    <div class="mb-4">
                        <label for="email" class="block text-sm font-medium text-gray-900 mb-2">
                            Email <span class="text-red-500">*</span>
                        </label>
                        <input
                            type="email"
                            id="email"
                            name="email"
                            value="${email}"
                            required
                            placeholder="example@email.com"
                            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                    </div>

                    <!-- Phone -->
                    <div class="mb-4">
                        <label for="phone" class="block text-sm font-medium text-gray-900 mb-2">
                            Số điện thoại
                        </label>
                        <input
                            type="tel"
                            id="phone"
                            name="phone"
                            value="${phone}"
                            placeholder="0123456789"
                            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                    </div>

                    <!-- Address -->
                    <div class="mb-4">
                        <label for="address" class="block text-sm font-medium text-gray-900 mb-2">
                            Địa chỉ
                        </label>
                        <textarea
                            id="address"
                            name="address"
                            rows="2"
                            placeholder="Số nhà, tên đường, quận/huyện, thành phố"
                            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500 resize-vertical"
                        >${address}</textarea>
                    </div>

                    <!-- Password -->
                    <div class="mb-4">
                        <label for="password" class="block text-sm font-medium text-gray-900 mb-2">
                            Mật khẩu <span class="text-red-500">*</span>
                        </label>
                        <input
                            type="password"
                            id="password"
                            name="password"
                            required
                            minlength="6"
                            placeholder="Tối thiểu 6 ký tự"
                            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                        <p class="mt-1 text-xs text-gray-500">Mật khẩu phải có ít nhất 6 ký tự</p>
                    </div>

                    <!-- Confirm Password -->
                    <div class="mb-6">
                        <label for="confirmPassword" class="block text-sm font-medium text-gray-900 mb-2">
                            Xác nhận mật khẩu <span class="text-red-500">*</span>
                        </label>
                        <input
                            type="password"
                            id="confirmPassword"
                            name="confirmPassword"
                            required
                            minlength="6"
                            placeholder="Nhập lại mật khẩu"
                            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                    </div>

                    <!-- Submit Button -->
                    <button
                        type="submit"
                        class="w-full bg-blue-600 text-white px-4 py-3 rounded-md hover:bg-blue-700 transition-colors font-medium"
                    >
                        Đăng ký
                    </button>

                </form>

                <!-- Divider -->
                <div class="my-6 flex items-center">
                    <div class="flex-1 border-t border-gray-200"></div>
                    <span class="px-4 text-sm text-gray-500">hoặc</span>
                    <div class="flex-1 border-t border-gray-200"></div>
                </div>

                <!-- Login Link -->
                <div class="text-center">
                    <p class="text-sm text-gray-600">
                        Đã có tài khoản?
                        <a href="${pageContext.request.contextPath}/login" class="text-blue-600 hover:text-blue-700 font-medium">
                            Đăng nhập ngay
                        </a>
                    </p>
                </div>

            </div>

            <!-- Back to Home -->
            <div class="text-center mt-6">
                <a href="${pageContext.request.contextPath}/" class="text-sm text-gray-600 hover:text-blue-600">
                    Quay lại trang chủ
                </a>
            </div>

        </div>
    </main>

    <!-- Footer -->
    <jsp:include page="/components/Footer.jsp" />

    <script>
        // Validate password match on form submit
        document.querySelector('form').addEventListener('submit', function(e) {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;

            if (password !== confirmPassword) {
                e.preventDefault();
                alert('Mật khẩu xác nhận không khớp!');
                return false;
            }
        });
    </script>

</body>
</html>

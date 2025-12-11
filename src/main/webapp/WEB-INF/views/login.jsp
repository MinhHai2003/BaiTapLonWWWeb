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
    <main class="flex-1 flex items-center justify-center py-12">
        <div class="max-w-md w-full mx-auto px-4">

            <!-- Card -->
            <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-8">

                <!-- Logo & Title -->
                <div class="text-center mb-8">
                    <h1 class="text-2xl font-semibold text-gray-900 mb-2">Đăng nhập</h1>
                    <p class="text-sm text-gray-600">Chào mừng bạn quay trở lại!</p>
                </div>

                <!-- Success Message -->
                <c:if test="${not empty successMessage}">
                    <div class="mb-6 bg-green-50 border border-green-200 rounded-md p-4">
                        <p class="text-sm text-green-800">${successMessage}</p>
                    </div>
                </c:if>

                <!-- Error Message -->
                <c:if test="${not empty error}">
                    <div class="mb-6 bg-red-50 border border-red-200 rounded-md p-4">
                        <p class="text-sm text-red-800">${error}</p>
                    </div>
                </c:if>

                <!-- Login Form -->
                <form method="POST" action="${pageContext.request.contextPath}/login">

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

                    <!-- Password -->
                    <div class="mb-6">
                        <label for="password" class="block text-sm font-medium text-gray-900 mb-2">
                            Mật khẩu <span class="text-red-500">*</span>
                        </label>
                        <input
                            type="password"
                            id="password"
                            name="password"
                            required
                            placeholder="Nhập mật khẩu"
                            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                    </div>

                    <!-- Hidden redirect field -->
                    <c:if test="${not empty param.redirect}">
                        <input type="hidden" name="redirect" value="${param.redirect}" />
                    </c:if>

                    <!-- Submit Button -->
                    <button
                        type="submit"
                        class="w-full bg-blue-600 text-white px-4 py-3 rounded-md hover:bg-blue-700 transition-colors font-medium"
                    >
                        Đăng nhập
                    </button>

                </form>

                <!-- Divider -->
                <div class="my-6 flex items-center">
                    <div class="flex-1 border-t border-gray-200"></div>
                    <span class="px-4 text-sm text-gray-500">hoặc</span>
                    <div class="flex-1 border-t border-gray-200"></div>
                </div>

                <!-- Register Link -->
                <div class="text-center">
                    <p class="text-sm text-gray-600">
                        Chưa có tài khoản?
                        <a href="${pageContext.request.contextPath}/register" class="text-blue-600 hover:text-blue-700 font-medium">
                            Đăng ký ngay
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

</body>
</html>

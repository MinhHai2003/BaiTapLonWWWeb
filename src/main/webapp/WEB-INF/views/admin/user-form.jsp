<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Sửa người dùng | PawFood Admin</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">

<header class="bg-white border-b border-gray-200 fixed top-0 left-0 right-0 z-50 h-16">
    <div class="flex items-center justify-between px-6 h-full">
        <a href="${pageContext.request.contextPath}/admin/dashboard" class="text-xl font-semibold text-blue-600">PawFood Admin</a>
        <div class="flex items-center gap-4">
            <span class="text-sm text-gray-600">Xin chào, <span class="font-medium text-gray-900">${sessionScope.user.fullName}</span></span>
            <a href="${pageContext.request.contextPath}/logout" class="text-sm text-gray-600 hover:text-gray-900">Đăng xuất</a>
        </div>
    </div>
</header>

<div class="flex pt-16">
    <jsp:include page="/components/AdminSidebar.jsp"><jsp:param name="currentPage" value="users" /></jsp:include>

    <main class="flex-1 ml-64 p-6">
        <div class="max-w-2xl mx-auto">
            <h1 class="text-2xl font-semibold text-gray-900 mb-6">Sửa thông tin người dùng</h1>

            <c:if test="${not empty error}">
                <div class="bg-red-50 border border-red-200 rounded-md p-4 mb-6"><p class="text-sm text-red-800">${error}</p></div>
            </c:if>

            <form method="POST" class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
                <input type="hidden" name="id" value="${user.id}" />

                <div class="mb-4">
                    <label class="block text-sm font-medium text-gray-900 mb-2">Email <span class="text-red-500">*</span></label>
                    <input type="email" name="email" value="${user.email}" required disabled class="w-full px-3 py-2 border border-gray-300 rounded-md bg-gray-100 cursor-not-allowed" />
                    <p class="text-xs text-gray-500 mt-1">Email không thể thay đổi</p>
                </div>

                <div class="mb-4">
                    <label class="block text-sm font-medium text-gray-900 mb-2">Họ tên <span class="text-red-500">*</span></label>
                    <input type="text" name="fullName" value="${user.fullName}" required class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500" />
                </div>

                <div class="mb-4">
                    <label class="block text-sm font-medium text-gray-900 mb-2">Số điện thoại</label>
                    <input type="text" name="phone" value="${user.phone}" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500" />
                </div>

                <div class="mb-4">
                    <label class="block text-sm font-medium text-gray-900 mb-2">Địa chỉ</label>
                    <textarea name="address" rows="3" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">${user.address}</textarea>
                </div>

                <div class="mb-6">
                    <label class="block text-sm font-medium text-gray-900 mb-2">Vai trò</label>
                    <select name="role" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                        <option value="customer" ${user.role == 'customer' ? 'selected' : ''}>Khách hàng</option>
                        <option value="admin" ${user.role == 'admin' ? 'selected' : ''}>Quản trị viên</option>
                    </select>
                </div>

                <div class="flex gap-4">
                    <button type="submit" class="bg-blue-600 text-white px-6 py-2 rounded-md hover:bg-blue-700">Cập nhật</button>
                    <a href="${pageContext.request.contextPath}/admin/users" class="bg-gray-100 text-gray-700 px-6 py-2 rounded-md hover:bg-gray-200">Hủy</a>
                </div>
            </form>
        </div>
    </main>
</div>

</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý người dùng | PawFood Admin</title>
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
        <div class="mx-auto">
            <h1 class="text-2xl font-semibold text-gray-900 mb-6">Quản lý người dùng</h1>

            <c:if test="${param.success == 'update'}">
                <div class="bg-green-50 border border-green-200 rounded-md p-4 mb-6"><p class="text-sm text-green-800">Cập nhật người dùng thành công!</p></div>
            </c:if>

            <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 mb-6">
                <form method="GET" class="flex gap-4">
                    <input type="text" name="search" value="${search}" placeholder="Tìm theo email, tên, số điện thoại..." class="flex-1 px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500" />
                    <button type="submit" class="bg-blue-600 text-white px-6 py-2 rounded-md hover:bg-blue-700">Tìm kiếm</button>
                    <c:if test="${not empty search}">
                        <a href="${pageContext.request.contextPath}/admin/users" class="bg-gray-100 text-gray-700 px-6 py-2 rounded-md hover:bg-gray-200">Xóa bộ lọc</a>
                    </c:if>
                </form>
            </div>

            <div class="bg-white rounded-lg shadow-sm border border-gray-200">
                <table class="w-full">
                    <thead class="bg-gray-50 border-b border-gray-200">
                        <tr>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Email</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Họ tên</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Số điện thoại</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Vai trò</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Hành động</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-200">
                        <c:choose>
                            <c:when test="${empty users}">
                                <tr><td colspan="5" class="px-6 py-8 text-center text-sm text-gray-500">Không tìm thấy người dùng nào</td></tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="user" items="${users}">
                                    <tr class="hover:bg-gray-50">
                                        <td class="px-6 py-4 text-sm text-gray-900">${user.email}</td>
                                        <td class="px-6 py-4 text-sm text-gray-900">${user.fullName}</td>
                                        <td class="px-6 py-4 text-sm text-gray-600">${user.phone}</td>
                                        <td class="px-6 py-4 text-sm">
                                            <c:choose>
                                                <c:when test="${user.role == 'admin'}">
                                                    <span class="px-2.5 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-800">Quản trị viên</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="px-2.5 py-0.5 rounded-full text-xs font-medium bg-gray-100 text-gray-800">Khách hàng</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="px-6 py-4 text-sm">
                                            <div class="flex gap-2">
                                                <a href="${pageContext.request.contextPath}/admin/user/edit?id=${user.id}" class="text-blue-600 hover:text-blue-700">Sửa</a>
                                                <c:if test="${user.role != 'admin'}">
                                                    <button onclick="deleteUser(${user.id}, '${user.email}')" class="text-red-600 hover:text-red-700">Xóa</button>
                                                </c:if>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </main>
</div>

<script src="${pageContext.request.contextPath}/js/admin.js"></script>
</body>
</html>

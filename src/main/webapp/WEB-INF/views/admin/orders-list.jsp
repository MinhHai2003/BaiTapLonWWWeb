<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Quản lý đơn hàng | PawFood Admin</title>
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
    <jsp:include page="/components/AdminSidebar.jsp"><jsp:param name="currentPage" value="orders" /></jsp:include>

    <main class="flex-1 ml-64 p-6">
        <div class="mx-auto">
            <h1 class="text-2xl font-semibold text-gray-900 mb-6">Quản lý đơn hàng</h1>

            <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 mb-6">
                <form method="GET" class="flex gap-4">
                    <input type="text" name="search" value="${search}" placeholder="Tìm theo tên, email, số điện thoại..." class="flex-1 px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500" />

                    <select name="status" class="px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                        <option value="">Tất cả trạng thái</option>
                        <option value="pending" ${selectedStatus == 'pending' ? 'selected' : ''}>Chờ xử lý</option>
                        <option value="processing" ${selectedStatus == 'processing' ? 'selected' : ''}>Đang xử lý</option>
                        <option value="completed" ${selectedStatus == 'completed' ? 'selected' : ''}>Hoàn thành</option>
                        <option value="cancelled" ${selectedStatus == 'cancelled' ? 'selected' : ''}>Đã hủy</option>
                    </select>

                    <button type="submit" class="bg-blue-600 text-white px-6 py-2 rounded-md hover:bg-blue-700">Tìm kiếm</button>

                    <c:if test="${not empty search or not empty selectedStatus}">
                        <a href="${pageContext.request.contextPath}/admin/orders" class="bg-gray-100 text-gray-700 px-6 py-2 rounded-md hover:bg-gray-200">Xóa bộ lọc</a>
                    </c:if>
                </form>
            </div>

            <div class="bg-white rounded-lg shadow-sm border border-gray-200">
                <table class="w-full">
                    <thead class="bg-gray-50 border-b border-gray-200">
                        <tr>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Mã đơn</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Khách hàng</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Ngày đặt</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Tổng tiền</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Trạng thái</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Hành động</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-200">
                        <c:choose>
                            <c:when test="${empty orders}">
                                <tr><td colspan="6" class="px-6 py-8 text-center text-sm text-gray-500">Không tìm thấy đơn hàng nào</td></tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="order" items="${orders}">
                                    <tr class="hover:bg-gray-50">
                                        <td class="px-6 py-4 text-sm font-medium text-gray-900">#${order.id}</td>
                                        <td class="px-6 py-4 text-sm text-gray-900">
                                            <div>${order.userName}</div>
                                            <div class="text-xs text-gray-500">${order.userEmail}</div>
                                        </td>
                                        <td class="px-6 py-4 text-sm text-gray-600">
                                            ${order.createdAt}
                                        </td>
                                        <td class="px-6 py-4 text-sm font-medium text-gray-900">
                                            <fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="" maxFractionDigits="0" /> VNĐ
                                        </td>
                                        <td class="px-6 py-4 text-sm">
                                            <c:choose>
                                                <c:when test="${order.status == 'pending'}">
                                                    <span class="px-2.5 py-0.5 rounded-full text-xs font-medium bg-yellow-100 text-yellow-800">Chờ xử lý</span>
                                                </c:when>
                                                <c:when test="${order.status == 'processing'}">
                                                    <span class="px-2.5 py-0.5 rounded-full text-xs font-medium bg-blue-100 text-blue-800">Đang xử lý</span>
                                                </c:when>
                                                <c:when test="${order.status == 'completed'}">
                                                    <span class="px-2.5 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800">Hoàn thành</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="px-2.5 py-0.5 rounded-full text-xs font-medium bg-red-100 text-red-800">Đã hủy</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="px-6 py-4 text-sm">
                                            <a href="${pageContext.request.contextPath}/admin/order?id=${order.id}" class="text-blue-600 hover:text-blue-700">Chi tiết</a>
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

</body>
</html>

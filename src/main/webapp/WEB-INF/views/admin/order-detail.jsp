<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chi tiết đơn hàng #${order.id} | PawFood Admin</title>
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
        <div class="max-w-5xl mx-auto">
            <div class="flex items-center justify-between mb-6">
                <h1 class="text-2xl font-semibold text-gray-900">Chi tiết đơn hàng #${order.id}</h1>
                <a href="${pageContext.request.contextPath}/admin/orders" class="text-sm text-blue-600 hover:text-blue-700">Quay lại danh sách</a>
            </div>

            <c:if test="${param.success == 'updateStatus'}">
                <div class="bg-green-50 border border-green-200 rounded-md p-4 mb-6"><p class="text-sm text-green-800">Cập nhật trạng thái đơn hàng thành công!</p></div>
            </c:if>

            <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-6">
                <!-- Customer Info -->
                <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
                    <h2 class="text-lg font-semibold text-gray-900 mb-4">Thông tin khách hàng</h2>
                    <dl class="space-y-2">
                        <div>
                            <dt class="text-sm text-gray-600">Họ tên:</dt>
                            <dd class="text-sm font-medium text-gray-900">${order.userName}</dd>
                        </div>
                        <div>
                            <dt class="text-sm text-gray-600">Email:</dt>
                            <dd class="text-sm font-medium text-gray-900">${order.userEmail}</dd>
                        </div>
                        <div>
                            <dt class="text-sm text-gray-600">Số điện thoại:</dt>
                            <dd class="text-sm font-medium text-gray-900">${order.phone}</dd>
                        </div>
                        <div>
                            <dt class="text-sm text-gray-600">Địa chỉ giao hàng:</dt>
                            <dd class="text-sm font-medium text-gray-900">${order.shippingAddress}</dd>
                        </div>
                    </dl>
                </div>

                <!-- Order Info -->
                <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
                    <h2 class="text-lg font-semibold text-gray-900 mb-4">Thông tin đơn hàng</h2>
                    <dl class="space-y-2">
                        <div>
                            <dt class="text-sm text-gray-600">Ngày đặt:</dt>
                            <dd class="text-sm font-medium text-gray-900">${order.createdAt}</dd>
                        </div>
                        <div>
                            <dt class="text-sm text-gray-600">Tổng tiền:</dt>
                            <dd class="text-lg font-semibold text-blue-600"><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="" maxFractionDigits="0" /> VNĐ</dd>
                        </div>
                        <div>
                            <dt class="text-sm text-gray-600">Trạng thái:</dt>
                            <dd>
                                <form method="POST" class="inline-flex items-center gap-2">
                                    <input type="hidden" name="id" value="${order.id}" />
                                    <input type="hidden" name="action" value="updateStatus" />
                                    <select name="status" onchange="this.form.submit()" class="px-3 py-1 border border-gray-300 rounded-md text-sm focus:outline-none focus:ring-2 focus:ring-blue-500">
                                        <option value="pending" ${order.status == 'pending' ? 'selected' : ''}>Chờ xử lý</option>
                                        <option value="processing" ${order.status == 'processing' ? 'selected' : ''}>Đang xử lý</option>
                                        <option value="completed" ${order.status == 'completed' ? 'selected' : ''}>Hoàn thành</option>
                                        <option value="cancelled" ${order.status == 'cancelled' ? 'selected' : ''}>Đã hủy</option>
                                    </select>
                                </form>
                            </dd>
                        </div>
                    </dl>
                </div>
            </div>

            <!-- Order Items -->
            <div class="bg-white rounded-lg shadow-sm border border-gray-200">
                <div class="px-6 py-4 border-b border-gray-200">
                    <h2 class="text-lg font-semibold text-gray-900">Chi tiết sản phẩm</h2>
                </div>
                <table class="w-full">
                    <thead class="bg-gray-50 border-b border-gray-200">
                        <tr>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Sản phẩm</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Đơn giá</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Số lượng</th>
                            <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Thành tiền</th>
                        </tr>
                    </thead>
                    <tbody class="divide-y divide-gray-200">
                        <c:forEach var="item" items="${order.orderItems}">
                            <tr>
                                <td class="px-6 py-4 text-sm text-gray-900">${item.productName}</td>
                                <td class="px-6 py-4 text-sm text-gray-900">
                                    <fmt:formatNumber value="${item.price}" type="currency" currencySymbol="" maxFractionDigits="0" /> VNĐ
                                </td>
                                <td class="px-6 py-4 text-sm text-gray-900">${item.quantity}</td>
                                <td class="px-6 py-4 text-sm font-medium text-gray-900">
                                    <fmt:formatNumber value="${item.price * item.quantity}" type="currency" currencySymbol="" maxFractionDigits="0" /> VNĐ
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                    <tfoot class="bg-gray-50 border-t border-gray-200">
                        <tr>
                            <td colspan="3" class="px-6 py-4 text-right text-sm font-semibold text-gray-900">Tổng cộng:</td>
                            <td class="px-6 py-4 text-sm font-semibold text-blue-600">
                                <fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="" maxFractionDigits="0" /> VNĐ
                            </td>
                        </tr>
                    </tfoot>
                </table>
            </div>
        </div>
    </main>
</div>

</body>
</html>

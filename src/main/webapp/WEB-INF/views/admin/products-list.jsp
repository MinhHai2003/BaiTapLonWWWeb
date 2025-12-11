<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách sản phẩm | PawFood Admin</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">

<!-- Admin Header -->
<header class="bg-white border-b border-gray-200 fixed top-0 left-0 right-0 z-50 h-16">
    <div class="flex items-center justify-between px-6 h-full">
        <div class="flex items-center gap-4">
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="text-xl font-semibold text-blue-600">
                PawFood Admin
            </a>
        </div>

        <div class="flex items-center gap-4">
            <span class="text-sm text-gray-600">
                Xin chào, <span class="font-medium text-gray-900">${sessionScope.user.fullName}</span>
            </span>
            <a href="${pageContext.request.contextPath}/logout" class="text-sm text-gray-600 hover:text-gray-900 transition-colors">
                Đăng xuất
            </a>
        </div>
    </div>
</header>

<!-- Main Layout -->
<div class="flex pt-16">
    <!-- Sidebar -->
    <jsp:include page="/components/AdminSidebar.jsp">
        <jsp:param name="currentPage" value="products" />
    </jsp:include>

    <!-- Main Content -->
    <main class="flex-1 ml-64 p-6">
        <div class="mx-auto">
            <!-- Page Header -->
            <div class="flex items-center justify-between mb-6">
                <h1 class="text-2xl font-semibold text-gray-900">Danh sách sản phẩm</h1>
                <a href="${pageContext.request.contextPath}/admin/product/edit"
                   class="bg-blue-600 text-white px-4 py-2 rounded-md hover:bg-blue-700 transition-colors">
                    Thêm sản phẩm mới
                </a>
            </div>

            <!-- Success Message -->
            <c:if test="${param.success == 'create'}">
                <div class="bg-green-50 border border-green-200 rounded-md p-4 mb-6">
                    <p class="text-sm text-green-800">Tạo sản phẩm mới thành công!</p>
                </div>
            </c:if>

            <c:if test="${param.success == 'update'}">
                <div class="bg-green-50 border border-green-200 rounded-md p-4 mb-6">
                    <p class="text-sm text-green-800">Cập nhật sản phẩm thành công!</p>
                </div>
            </c:if>

            <!-- Search and Filter -->
            <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 mb-6">
                <form method="GET" action="${pageContext.request.contextPath}/admin/products" class="flex gap-4">
                    <div class="flex-1">
                        <input type="text" name="search" value="${search}"
                               placeholder="Tìm kiếm sản phẩm..."
                               class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500" />
                    </div>

                    <div class="w-64">
                        <select name="categoryId"
                                class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">
                            <option value="">Tất cả loại sản phẩm</option>
                            <c:forEach var="category" items="${categories}">
                                <option value="${category.id}" ${selectedCategoryId == category.id ? 'selected' : ''}>
                                    ${category.name}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <button type="submit"
                            class="bg-blue-600 text-white px-6 py-2 rounded-md hover:bg-blue-700 transition-colors">
                        Tìm kiếm
                    </button>

                    <c:if test="${not empty search or not empty selectedCategoryId}">
                        <a href="${pageContext.request.contextPath}/admin/products"
                           class="bg-gray-100 text-gray-700 px-6 py-2 rounded-md hover:bg-gray-200 transition-colors">
                            Xóa bộ lọc
                        </a>
                    </c:if>
                </form>
            </div>

            <!-- Products Table -->
            <div class="bg-white rounded-lg shadow-sm border border-gray-200">
                <div class="overflow-x-auto">
                    <table class="w-full">
                        <thead class="bg-gray-50 border-b border-gray-200">
                            <tr>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Hình ảnh</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Tên sản phẩm</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Loại</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Giá</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Tồn kho</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Trạng thái</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Hành động</th>
                            </tr>
                        </thead>
                        <tbody class="bg-white divide-y divide-gray-200">
                            <c:choose>
                                <c:when test="${empty products}">
                                    <tr>
                                        <td colspan="7" class="px-6 py-8 text-center text-sm text-gray-500">
                                            Không tìm thấy sản phẩm nào
                                        </td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="product" items="${products}">
                                        <tr class="hover:bg-gray-50 transition-colors">
                                            <td class="px-6 py-4">
                                                <c:choose>
                                                    <c:when test="${not empty product.imageUrl}">
                                                        <img src="${product.imageUrl}"
                                                             alt="${product.name}"
                                                             class="w-16 h-16 object-cover rounded-md"
                                                             onerror="this.onerror=null; this.style.display='none'; this.nextElementSibling.style.display='flex';" />
                                                        <div class="w-16 h-16 bg-gray-200 rounded-md items-center justify-center" style="display:none;">
                                                            <svg class="w-8 h-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
                                                            </svg>
                                                        </div>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <div class="w-16 h-16 bg-gray-200 rounded-md flex items-center justify-center">
                                                            <svg class="w-8 h-8 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
                                                            </svg>
                                                        </div>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="px-6 py-4">
                                                <div class="text-sm font-medium text-gray-900">${product.name}</div>
                                                <div class="text-sm text-gray-500">${product.description}</div>
                                            </td>
                                            <td class="px-6 py-4 text-sm text-gray-600">${product.categoryName}</td>
                                            <td class="px-6 py-4 text-sm font-medium text-gray-900">
                                                <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="" maxFractionDigits="0" /> VNĐ
                                            </td>
                                            <td class="px-6 py-4 text-sm text-gray-600">
                                                <c:choose>
                                                    <c:when test="${product.stockQuantity == 0}">
                                                        <span class="text-red-600 font-medium">Hết hàng</span>
                                                    </c:when>
                                                    <c:when test="${product.stockQuantity < 10}">
                                                        <span class="text-yellow-600 font-medium">${product.stockQuantity}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        ${product.stockQuantity}
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="px-6 py-4 text-sm">
                                                <c:choose>
                                                    <c:when test="${product.active}">
                                                        <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-green-100 text-green-800">
                                                            Hoạt động
                                                        </span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-medium bg-gray-100 text-gray-800">
                                                            Tạm ngưng
                                                        </span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="px-6 py-4 text-sm">
                                                <div class="flex items-center gap-2">
                                                    <a href="${pageContext.request.contextPath}/admin/product/edit?id=${product.id}"
                                                       class="text-blue-600 hover:text-blue-700 transition-colors">
                                                        Sửa
                                                    </a>
                                                    <button onclick="deleteProduct(${product.id}, '${product.name}')"
                                                            class="text-red-600 hover:text-red-700 transition-colors">
                                                        Xóa
                                                    </button>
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
        </div>
    </main>
</div>

<script src="${pageContext.request.contextPath}/js/admin.js"></script>

</body>
</html>

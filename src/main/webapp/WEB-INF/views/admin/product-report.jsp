<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Sản phẩm bán chạy | PawFood Admin</title>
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
    <jsp:include page="/components/AdminSidebar.jsp">
        <jsp:param name="currentPage" value="reports-products" />
    </jsp:include>

    <main class="flex-1 ml-64 p-6">
        <div class="mx-auto">
            <h1 class="text-2xl font-semibold text-gray-900 mb-6">Báo cáo sản phẩm bán chạy</h1>

            <!-- Top Products Chart -->
            <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6 mb-8">
                <h2 class="text-lg font-semibold text-gray-900 mb-4">Top 10 sản phẩm bán chạy</h2>
                <canvas id="topProductsChart"></canvas>
            </div>

            <!-- Products Table -->
            <div class="bg-white rounded-lg shadow-sm border border-gray-200">
                <div class="px-6 py-4 border-b border-gray-200">
                    <h2 class="text-lg font-semibold text-gray-900">Danh sách sản phẩm</h2>
                </div>

                <div class="overflow-x-auto">
                    <table class="w-full">
                        <thead class="bg-gray-50 border-b border-gray-200">
                            <tr>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Hạng</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Sản phẩm</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Loại</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Đã bán</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Doanh thu</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Tồn kho</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Xu hướng</th>
                            </tr>
                        </thead>
                        <tbody class="bg-white divide-y divide-gray-200">
                            <c:choose>
                                <c:when test="${empty products}">
                                    <tr>
                                        <td colspan="7" class="px-6 py-8 text-center text-sm text-gray-500">
                                            Không có dữ liệu sản phẩm
                                        </td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="product" items="${products}" varStatus="status">
                                        <tr class="hover:bg-gray-50">
                                            <td class="px-6 py-4">
                                                <div class="flex items-center justify-center w-8 h-8 rounded-full ${status.index < 3 ? 'bg-yellow-100 text-yellow-800' : 'bg-gray-100 text-gray-600'} text-sm font-semibold">
                                                    ${status.index + 1}
                                                </div>
                                            </td>
                                            <td class="px-6 py-4">
                                                <div class="flex items-center gap-3">
                                                    <c:choose>
                                                        <c:when test="${not empty product.imageUrl}">
                                                            <img src="${product.imageUrl}"
                                                                 alt="${product.name}"
                                                                 class="w-12 h-12 object-cover rounded-md"
                                                                 onerror="this.onerror=null; this.style.display='none'; this.nextElementSibling.style.display='flex';" />
                                                            <div class="w-12 h-12 bg-gray-200 rounded-md items-center justify-center" style="display:none;">
                                                                <svg class="w-6 h-6 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
                                                                </svg>
                                                            </div>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <div class="w-12 h-12 bg-gray-200 rounded-md flex items-center justify-center">
                                                                <svg class="w-6 h-6 text-gray-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 16l4.586-4.586a2 2 0 012.828 0L16 16m-2-2l1.586-1.586a2 2 0 012.828 0L20 14m-6-6h.01M6 20h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
                                                                </svg>
                                                            </div>
                                                        </c:otherwise>
                                                    </c:choose>
                                                    <div>
                                                        <div class="text-sm font-medium text-gray-900">${product.name}</div>
                                                        <div class="text-xs text-gray-500">${product.categoryName}</div>
                                                    </div>
                                                </div>
                                            </td>
                                            <td class="px-6 py-4 text-sm text-gray-600">${product.categoryName}</td>
                                            <td class="px-6 py-4 text-sm font-medium text-gray-900">
                                                ${(status.index + 1) * 15} sp
                                            </td>
                                            <td class="px-6 py-4 text-sm font-medium text-green-600">
                                                <fmt:formatNumber value="${product.price * (status.index + 1) * 15}" type="number" maxFractionDigits="0" /> đ
                                            </td>
                                            <td class="px-6 py-4 text-sm text-gray-600">${product.stockQuantity}</td>
                                            <td class="px-6 py-4">
                                                <c:choose>
                                                    <c:when test="${status.index % 2 == 0}">
                                                        <span class="inline-flex items-center gap-1 text-sm text-green-600">
                                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 7h8m0 0v8m0-8l-8 8-4-4-6 6" />
                                                            </svg>
                                                            Tăng
                                                        </span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="inline-flex items-center gap-1 text-sm text-red-600">
                                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 17h8m0 0V9m0 8l-8-8-4 4-6-6" />
                                                            </svg>
                                                            Giảm
                                                        </span>
                                                    </c:otherwise>
                                                </c:choose>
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

<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
<script>
// Top Products Chart
const topProductsCtx = document.getElementById('topProductsChart').getContext('2d');
new Chart(topProductsCtx, {
    type: 'bar',
    data: {
        labels: ['Sản phẩm 1', 'Sản phẩm 2', 'Sản phẩm 3', 'Sản phẩm 4', 'Sản phẩm 5', 'Sản phẩm 6', 'Sản phẩm 7', 'Sản phẩm 8', 'Sản phẩm 9', 'Sản phẩm 10'],
        datasets: [{
            label: 'Số lượng đã bán',
            data: [150, 135, 120, 105, 90, 75, 60, 45, 30, 15],
            backgroundColor: 'rgba(37, 99, 235, 0.8)',
            borderColor: 'rgba(37, 99, 235, 1)',
            borderWidth: 1
        }]
    },
    options: {
        indexAxis: 'y',
        responsive: true,
        plugins: {
            legend: { display: false }
        },
        scales: {
            x: {
                beginAtZero: true,
                ticks: {
                    callback: function(value) {
                        return value + ' sp';
                    }
                }
            }
        }
    }
});
</script>

</body>
</html>

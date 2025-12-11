<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Báo cáo doanh thu | PawFood Admin</title>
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
        <jsp:param name="currentPage" value="reports-sales" />
    </jsp:include>

    <main class="flex-1 ml-64 p-6">
        <div class="mx-auto">
            <h1 class="text-2xl font-semibold text-gray-900 mb-6">Báo cáo doanh thu</h1>

            <!-- Statistics Cards -->
            <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8">
                <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
                    <div class="flex items-center justify-between mb-2">
                        <h3 class="text-sm font-medium text-gray-600">Tổng doanh thu</h3>
                        <svg class="w-8 h-8 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z" />
                        </svg>
                    </div>
                    <p class="text-2xl font-semibold text-gray-900">
                        <fmt:formatNumber value="${totalRevenue}" type="number" maxFractionDigits="0" /> đ
                    </p>
                    <p class="text-xs text-gray-500 mt-1">Tất cả thời gian</p>
                </div>

                <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
                    <div class="flex items-center justify-between mb-2">
                        <h3 class="text-sm font-medium text-gray-600">Doanh thu hôm nay</h3>
                        <svg class="w-8 h-8 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 7h8m0 0v8m0-8l-8 8-4-4-6 6" />
                        </svg>
                    </div>
                    <p class="text-2xl font-semibold text-gray-900">
                        <fmt:formatNumber value="${todayRevenue}" type="number" maxFractionDigits="0" /> đ
                    </p>
                    <p class="text-xs text-green-600 mt-1">+12.5% so với hôm qua</p>
                </div>

                <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
                    <div class="flex items-center justify-between mb-2">
                        <h3 class="text-sm font-medium text-gray-600">Tổng đơn hàng</h3>
                        <svg class="w-8 h-8 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2" />
                        </svg>
                    </div>
                    <p class="text-2xl font-semibold text-gray-900">${totalOrders}</p>
                    <p class="text-xs text-gray-500 mt-1">Đơn hàng đã hoàn thành</p>
                </div>

                <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
                    <div class="flex items-center justify-between mb-2">
                        <h3 class="text-sm font-medium text-gray-600">Giá trị TB/đơn</h3>
                        <svg class="w-8 h-8 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 12l3-3 3 3 4-4M8 21l4-4 4 4M3 4h18M4 4h16v12a1 1 0 01-1 1H5a1 1 0 01-1-1V4z" />
                        </svg>
                    </div>
                    <p class="text-2xl font-semibold text-gray-900">
                        <fmt:formatNumber value="${avgOrderValue}" type="number" maxFractionDigits="0" /> đ
                    </p>
                    <p class="text-xs text-gray-500 mt-1">Trung bình mỗi đơn</p>
                </div>
            </div>

            <!-- Revenue Chart -->
            <div class="grid grid-cols-1 lg:grid-cols-2 gap-6 mb-8">
                <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
                    <h2 class="text-lg font-semibold text-gray-900 mb-4">Doanh thu theo tháng</h2>
                    <canvas id="monthlyRevenueChart"></canvas>
                </div>

                <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
                    <h2 class="text-lg font-semibold text-gray-900 mb-4">Doanh thu theo loại sản phẩm</h2>
                    <div class="h-64">
                        <canvas id="categoryRevenueChart"></canvas>
                    </div>
                </div>
            </div>

            <!-- Revenue Table -->
            <div class="bg-white rounded-lg shadow-sm border border-gray-200">
                <div class="px-6 py-4 border-b border-gray-200">
                    <h2 class="text-lg font-semibold text-gray-900">Doanh thu chi tiết theo ngày</h2>
                </div>
                <div class="overflow-x-auto">
                    <table class="w-full">
                        <thead class="bg-gray-50 border-b border-gray-200">
                            <tr>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Ngày</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Số đơn</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Doanh thu</th>
                                <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">TB/đơn</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-gray-200">
                            <tr class="hover:bg-gray-50">
                                <td class="px-6 py-4 text-sm text-gray-900">11/11/2025</td>
                                <td class="px-6 py-4 text-sm text-gray-600">5</td>
                                <td class="px-6 py-4 text-sm font-medium text-gray-900">1,250,000 đ</td>
                                <td class="px-6 py-4 text-sm text-gray-600">250,000 đ</td>
                            </tr>
                            <tr class="hover:bg-gray-50">
                                <td class="px-6 py-4 text-sm text-gray-900">10/11/2025</td>
                                <td class="px-6 py-4 text-sm text-gray-600">8</td>
                                <td class="px-6 py-4 text-sm font-medium text-gray-900">2,400,000 đ</td>
                                <td class="px-6 py-4 text-sm text-gray-600">300,000 đ</td>
                            </tr>
                            <tr class="hover:bg-gray-50">
                                <td class="px-6 py-4 text-sm text-gray-900">09/11/2025</td>
                                <td class="px-6 py-4 text-sm text-gray-600">6</td>
                                <td class="px-6 py-4 text-sm font-medium text-gray-900">1,600,000 đ</td>
                                <td class="px-6 py-4 text-sm text-gray-600">266,667 đ</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </main>
</div>

<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
<script>
// Monthly Revenue Chart
const monthlyCtx = document.getElementById('monthlyRevenueChart').getContext('2d');
new Chart(monthlyCtx, {
    type: 'line',
    data: {
        labels: ['T1', 'T2', 'T3', 'T4', 'T5', 'T6', 'T7', 'T8', 'T9', 'T10', 'T11', 'T12'],
        datasets: [{
            label: 'Doanh thu (VNĐ)',
            data: [12000000, 15000000, 13000000, 18000000, 16000000, 19000000, 22000000, 21000000, 23000000, 25000000, 24000000, 26000000],
            borderColor: 'rgba(37, 99, 235, 1)',
            backgroundColor: 'rgba(37, 99, 235, 0.1)',
            tension: 0.4,
            fill: true
        }]
    },
    options: {
        responsive: true,
        plugins: {
            legend: { display: false }
        },
        scales: {
            y: {
                beginAtZero: true,
                ticks: {
                    callback: function(value) {
                        return (value / 1000000) + 'M đ';
                    }
                }
            }
        }
    }
});

// Category Revenue Chart
const categoryCtx = document.getElementById('categoryRevenueChart').getContext('2d');
new Chart(categoryCtx, {
    type: 'pie',
    data: {
        labels: ['Thức ăn chó', 'Thức ăn mèo', 'Phụ kiện', 'Đồ chơi', 'Vệ sinh'],
        datasets: [{
            data: [8500000, 7200000, 4300000, 3100000, 2500000],
            backgroundColor: [
                'rgba(37, 99, 235, 0.8)',
                'rgba(34, 197, 94, 0.8)',
                'rgba(234, 179, 8, 0.8)',
                'rgba(239, 68, 68, 0.8)',
                'rgba(168, 85, 247, 0.8)'
            ]
        }]
    },
    options: {
        responsive: true,
        maintainAspectRatio: false,
        plugins: {
            legend: {
                position: 'bottom'
            }
        }
    }
});
</script>

</body>
</html>

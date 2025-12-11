<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%--
    AdminSidebar Component
    Sử dụng: <jsp:include page="/components/AdminSidebar.jsp" />
    Parameter: currentPage - để highlight active menu item
--%>

<aside class="w-64 bg-gray-50 border-r border-gray-200 min-h-screen fixed left-0 top-16 overflow-y-auto">
    <nav class="p-4">
        <!-- Dashboard -->
        <div class="mb-6">
            <h3 class="px-3 mb-2 text-xs font-semibold text-gray-500 uppercase tracking-wider">
                Tổng quan
            </h3>
            <a href="${pageContext.request.contextPath}/admin/dashboard"
               class="flex items-center gap-3 px-3 py-2 text-sm rounded-md transition-colors ${param.currentPage == 'dashboard' ? 'bg-blue-100 text-blue-600 font-medium' : 'text-gray-700 hover:bg-gray-100'}">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6" />
                </svg>
                <span>Bảng điều khiển</span>
            </a>
        </div>

        <!-- Product Management -->
        <div class="mb-6">
            <h3 class="px-3 mb-2 text-xs font-semibold text-gray-500 uppercase tracking-wider">
                Quản lý sản phẩm
            </h3>
            <div class="space-y-1">
                <a href="${pageContext.request.contextPath}/admin/products"
                   class="flex items-center gap-3 px-3 py-2 text-sm rounded-md transition-colors ${param.currentPage == 'products' ? 'bg-blue-100 text-blue-600 font-medium' : 'text-gray-700 hover:bg-gray-100'}">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 7l-8-4-8 4m16 0l-8 4m8-4v10l-8 4m0-10L4 7m8 4v10M4 7v10l8 4" />
                    </svg>
                    <span>Danh sách sản phẩm</span>
                </a>

                <a href="${pageContext.request.contextPath}/admin/products/add"
                   class="flex items-center gap-3 px-3 py-2 text-sm rounded-md transition-colors ${param.currentPage == 'products-add' ? 'bg-blue-100 text-blue-600 font-medium' : 'text-gray-700 hover:bg-gray-100'}">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4v16m8-8H4" />
                    </svg>
                    <span>Thêm sản phẩm mới</span>
                </a>

                <a href="${pageContext.request.contextPath}/admin/categories"
                   class="flex items-center gap-3 px-3 py-2 text-sm rounded-md transition-colors ${param.currentPage == 'categories' ? 'bg-blue-100 text-blue-600 font-medium' : 'text-gray-700 hover:bg-gray-100'}">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 7h.01M7 3h5c.512 0 1.024.195 1.414.586l7 7a2 2 0 010 2.828l-7 7a2 2 0 01-2.828 0l-7-7A1.994 1.994 0 013 12V7a4 4 0 014-4z" />
                    </svg>
                    <span>Loại sản phẩm</span>
                </a>
            </div>
        </div>

        <!-- Order Management -->
        <div class="mb-6">
            <h3 class="px-3 mb-2 text-xs font-semibold text-gray-500 uppercase tracking-wider">
                Quản lý đơn hàng
            </h3>
            <div class="space-y-1">
                <a href="${pageContext.request.contextPath}/admin/orders"
                   class="flex items-center gap-3 px-3 py-2 text-sm rounded-md transition-colors ${param.currentPage == 'orders' ? 'bg-blue-100 text-blue-600 font-medium' : 'text-gray-700 hover:bg-gray-100'}">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2m-3 7h3m-3 4h3m-6-4h.01M9 16h.01" />
                    </svg>
                    <span>Danh sách đơn hàng</span>
                </a>
            </div>
        </div>

        <!-- User Management -->
        <div class="mb-6">
            <h3 class="px-3 mb-2 text-xs font-semibold text-gray-500 uppercase tracking-wider">
                Quản lý người dùng
            </h3>
            <div class="space-y-1">
                <a href="${pageContext.request.contextPath}/admin/users"
                   class="flex items-center gap-3 px-3 py-2 text-sm rounded-md transition-colors ${param.currentPage == 'users' ? 'bg-blue-100 text-blue-600 font-medium' : 'text-gray-700 hover:bg-gray-100'}">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z" />
                    </svg>
                    <span>Tài khoản khách hàng</span>
                </a>
            </div>
        </div>

        <!-- Reports -->
        <div class="mb-6">
            <h3 class="px-3 mb-2 text-xs font-semibold text-gray-500 uppercase tracking-wider">
                Báo cáo
            </h3>
            <div class="space-y-1">
                <a href="${pageContext.request.contextPath}/admin/reports/sales"
                   class="flex items-center gap-3 px-3 py-2 text-sm rounded-md transition-colors ${param.currentPage == 'reports-sales' ? 'bg-blue-100 text-blue-600 font-medium' : 'text-gray-700 hover:bg-gray-100'}">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z" />
                    </svg>
                    <span>Báo cáo doanh thu</span>
                </a>

                <a href="${pageContext.request.contextPath}/admin/reports/products"
                   class="flex items-center gap-3 px-3 py-2 text-sm rounded-md transition-colors ${param.currentPage == 'reports-products' ? 'bg-blue-100 text-blue-600 font-medium' : 'text-gray-700 hover:bg-gray-100'}">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 8v8m-4-5v5m-4-2v2m-2 4h12a2 2 0 002-2V6a2 2 0 00-2-2H6a2 2 0 00-2 2v12a2 2 0 002 2z" />
                    </svg>
                    <span>Sản phẩm bán chạy</span>
                </a>
            </div>
        </div>

        <!-- Settings -->
        <div class="mb-6">
            <h3 class="px-3 mb-2 text-xs font-semibold text-gray-500 uppercase tracking-wider">
                Cài đặt
            </h3>
            <div class="space-y-1">
                <a href="${pageContext.request.contextPath}/admin/settings"
                   class="flex items-center gap-3 px-3 py-2 text-sm rounded-md transition-colors ${param.currentPage == 'settings' ? 'bg-blue-100 text-blue-600 font-medium' : 'text-gray-700 hover:bg-gray-100'}">
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z" />
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z" />
                    </svg>
                    <span>Cài đặt chung</span>
                </a>
            </div>
        </div>

        <!-- Back to Website -->
        <div class="border-t border-gray-200 pt-4">
            <a href="${pageContext.request.contextPath}/"
               class="flex items-center gap-3 px-3 py-2 text-sm text-gray-700 hover:bg-gray-100 rounded-md transition-colors">
                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18" />
                </svg>
                <span>Về trang chủ</span>
            </a>
        </div>
    </nav>
</aside>

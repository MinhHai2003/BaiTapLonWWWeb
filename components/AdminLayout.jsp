<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%--
    AdminLayout Component - Wrapper layout cho tất cả admin pages
    Parameters:
    - pageTitle: Tiêu đề trang
    - currentPage: Trang hiện tại (dashboard, products, categories, users, orders, etc.)
    - content: Nội dung chính của trang
--%>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${param.pageTitle} | PawFood Admin</title>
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

<!-- Main Layout: Sidebar + Content -->
<div class="flex pt-16">
    <!-- Sidebar -->
    <jsp:include page="/components/AdminSidebar.jsp">
        <jsp:param name="currentPage" value="${param.currentPage}" />
    </jsp:include>

    <!-- Main Content -->
    <main class="flex-1 ml-64 p-6">
        <jsp:include page="${param.contentPage}" />
    </main>
</div>

<!-- Admin JavaScript -->
<script src="${pageContext.request.contextPath}/js/admin.js"></script>

</body>
</html>

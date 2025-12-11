<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>${isEdit ? 'Sửa' : 'Thêm'} loại sản phẩm | PawFood Admin</title>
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
    <jsp:include page="/components/AdminSidebar.jsp"><jsp:param name="currentPage" value="categories" /></jsp:include>

    <main class="flex-1 ml-64 p-6">
        <div class="max-w-2xl mx-auto">
            <h1 class="text-2xl font-semibold text-gray-900 mb-6">${isEdit ? 'Sửa' : 'Thêm'} loại sản phẩm</h1>

            <c:if test="${not empty error}">
                <div class="bg-red-50 border border-red-200 rounded-md p-4 mb-6"><p class="text-sm text-red-800">${error}</p></div>
            </c:if>

            <form method="POST" class="bg-white rounded-lg shadow-sm border border-gray-200 p-6">
                <c:if test="${isEdit}"><input type="hidden" name="id" value="${category.id}" /></c:if>

                <div class="mb-4">
                    <label class="block text-sm font-medium text-gray-900 mb-2">Tên loại sản phẩm <span class="text-red-500">*</span></label>
                    <input type="text" name="name" value="${category.name}" required class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500" />
                </div>

                <div class="mb-4">
                    <label class="block text-sm font-medium text-gray-900 mb-2">Mô tả</label>
                    <textarea name="description" rows="4" class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500">${category.description}</textarea>
                </div>

                <div class="mb-6">
                    <label class="flex items-center gap-2">
                        <input type="checkbox" name="active" ${category.active or not isEdit ? 'checked' : ''} class="w-4 h-4 text-blue-600 border-gray-300 rounded" />
                        <span class="text-sm text-gray-900">Kích hoạt loại sản phẩm</span>
                    </label>
                </div>

                <div class="flex gap-4">
                    <button type="submit" class="bg-blue-600 text-white px-6 py-2 rounded-md hover:bg-blue-700">${isEdit ? 'Cập nhật' : 'Tạo mới'}</button>
                    <a href="${pageContext.request.contextPath}/admin/categories" class="bg-gray-100 text-gray-700 px-6 py-2 rounded-md hover:bg-gray-200">Hủy</a>
                </div>
            </form>
        </div>
    </main>
</div>

</body>
</html>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle} - PawFood</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen flex flex-col">

    <!-- Header -->
    <jsp:include page="/components/Header.jsp" />

    <!-- Main Content -->
    <main class="flex-1">
        <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">

            <!-- Page Header -->
            <div class="mb-6">
                <h1 class="text-2xl font-semibold text-gray-900 mb-2">
                    <c:choose>
                        <c:when test="${not empty selectedCategory}">
                            ${selectedCategory.name}
                        </c:when>
                        <c:when test="${not empty keyword}">
                            Kết quả tìm kiếm: "${keyword}"
                        </c:when>
                        <c:otherwise>
                            Sản phẩm cho thú cưng
                        </c:otherwise>
                    </c:choose>
                </h1>
                <p class="text-base text-gray-600">
                    <c:choose>
                        <c:when test="${not empty selectedCategory && not empty selectedCategory.description}">
                            ${selectedCategory.description}
                        </c:when>
                        <c:otherwise>
                            Khám phá bộ sưu tập thức ăn chất lượng cao cho chó mèo
                        </c:otherwise>
                    </c:choose>
                </p>
            </div>

            <!-- Filters & Search -->
            <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-4 mb-6">
                <form method="GET" action="${pageContext.request.contextPath}/products" class="grid grid-cols-1 md:grid-cols-4 gap-4">

                    <!-- Search -->
                    <div class="md:col-span-2">
                        <label class="block text-sm font-medium text-gray-900 mb-2">Tìm kiếm</label>
                        <input
                            type="text"
                            name="keyword"
                            value="${keyword}"
                            placeholder="Tìm kiếm sản phẩm..."
                            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        />
                    </div>

                    <!-- Category Filter -->
                    <div>
                        <label class="block text-sm font-medium text-gray-900 mb-2">Loại sản phẩm</label>
                        <select
                            name="categoryId"
                            class="w-full px-3 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-blue-500"
                        >
                            <option value="">Tất cả danh mục</option>
                            <c:forEach items="${categories}" var="category">
                                <option value="${category.id}"
                                    ${selectedCategory != null && selectedCategory.id == category.id ? 'selected' : ''}>
                                    ${category.name}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <!-- Submit Button -->
                    <div class="flex items-end">
                        <button
                            type="submit"
                            class="w-full bg-blue-600 text-white px-4 py-2 rounded-md hover:bg-blue-700 transition-colors"
                        >
                            Tìm kiếm
                        </button>
                    </div>
                </form>
            </div>

            <!-- Products Count -->
            <c:if test="${not empty products}">
                <div class="mb-4">
                    <p class="text-sm text-gray-600">
                        Hiển thị <span class="font-medium">${products.size()}</span> sản phẩm
                    </p>
                </div>
            </c:if>

            <!-- Products Grid -->
            <c:choose>
                <c:when test="${not empty products}">
                    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
                        <c:forEach items="${products}" var="product">
                            <c:set var="product" value="${product}" scope="request" />
                            <jsp:include page="/components/ProductCard.jsp" />
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <!-- Empty State -->
                    <div class="bg-white rounded-lg shadow-sm border border-gray-200 p-12 text-center">
                        <svg class="w-16 h-16 text-gray-400 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20 13V6a2 2 0 00-2-2H6a2 2 0 00-2 2v7m16 0v5a2 2 0 01-2 2H6a2 2 0 01-2-2v-5m16 0h-2.586a1 1 0 00-.707.293l-2.414 2.414a1 1 0 01-.707.293h-3.172a1 1 0 01-.707-.293l-2.414-2.414A1 1 0 006.586 13H4" />
                        </svg>
                        <h3 class="text-lg font-medium text-gray-900 mb-2">Không tìm thấy sản phẩm</h3>
                        <p class="text-sm text-gray-600 mb-4">
                            <c:choose>
                                <c:when test="${not empty keyword}">
                                    Không tìm thấy sản phẩm nào phù hợp với từ khóa "${keyword}"
                                </c:when>
                                <c:otherwise>
                                    Hiện tại chưa có sản phẩm nào trong danh mục này
                                </c:otherwise>
                            </c:choose>
                        </p>
                        <a href="${pageContext.request.contextPath}/products"
                           class="inline-block bg-blue-600 text-white px-6 py-2 rounded-md hover:bg-blue-700 transition-colors">
                            Xem tất cả sản phẩm
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>

        </div>
    </main>

    <!-- Footer -->
    <jsp:include page="/components/Footer.jsp" />

</body>
</html>

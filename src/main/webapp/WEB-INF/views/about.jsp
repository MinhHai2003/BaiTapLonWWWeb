<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Về chúng tôi - PawFood</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50">

<!-- Header -->
<jsp:include page="/components/Header.jsp" />

<!-- Hero Banner -->
<div class="relative h-96 bg-gradient-to-r from-blue-600 to-blue-800 overflow-hidden">
    <img src="https://images.unsplash.com/photo-1450778869180-41d0601e046e?w=1920&h=600&fit=crop"
         alt="Pets"
         class="absolute inset-0 w-full h-full object-cover opacity-20" />
    <div class="relative max-w-7xl mx-auto px-4 h-full flex items-center justify-center">
        <div class="text-center text-white">
            <h1 class="text-4xl md:text-5xl font-bold mb-4">Về PawFood</h1>
            <p class="text-xl md:text-2xl text-blue-100 max-w-2xl mx-auto">
                Chúng tôi cung cấp thực phẩm chất lượng cao cho thú cưng của bạn
            </p>
        </div>
    </div>
</div>

<!-- Main Content -->
<main class="py-12 bg-gray-50">
    <div class="max-w-7xl mx-auto px-4">

        <!-- Story Section -->
        <div class="bg-white rounded-lg border border-gray-200 p-8 mb-8">
            <div class="grid grid-cols-1 lg:grid-cols-2 gap-8 items-center">
                <div>
                    <h2 class="text-2xl font-semibold text-gray-900 mb-4">Câu chuyện của chúng tôi</h2>
                    <div class="space-y-4 text-base text-gray-600 leading-relaxed">
                        <p>
                            PawFood được thành lập với sứ mệnh mang đến những sản phẩm thực phẩm chất lượng cao nhất
                            cho thú cưng của bạn. Chúng tôi hiểu rằng thú cưng không chỉ là vật nuôi, mà là những thành viên
                            quan trọng trong gia đình bạn.
                        </p>
                        <p>
                            Với hơn 10 năm kinh nghiệm trong ngành, chúng tôi tự hào là đối tác tin cậy của hàng nghìn
                            chủ nuôi chó mèo trên toàn quốc. Mỗi sản phẩm đều được chọn lọc kỹ càng, đảm bảo an toàn
                            và dinh dưỡng tối ưu cho người bạn bốn chân của bạn.
                        </p>
                        <p>
                            Chúng tôi cam kết không ngừng nỗ lực để mang đến dịch vụ tốt nhất, sản phẩm chất lượng nhất
                            và sự chăm sóc tận tâm nhất cho cộng đồng yêu thú cưng.
                        </p>
                    </div>
                </div>
                <div class="rounded-lg h-80 overflow-hidden">
                    <img src="https://images.unsplash.com/photo-1601758228041-f3b2795255f1?w=800&h=600&fit=crop"
                         alt="Happy pets with quality food"
                         class="w-full h-full object-cover" />
                </div>
            </div>
        </div>

        <!-- Values Section -->
        <div class="mb-8">
            <h2 class="text-2xl font-semibold text-gray-900 mb-6 text-center">Giá trị cốt lõi</h2>
            <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                <!-- Value 1 -->
                <div class="bg-white rounded-lg border border-gray-200 p-6 text-center">
                    <div class="w-12 h-12 bg-blue-100 rounded-lg flex items-center justify-center mx-auto mb-4">
                        <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
                        </svg>
                    </div>
                    <h3 class="text-lg font-semibold text-gray-900 mb-2">Chất lượng đảm bảo</h3>
                    <p class="text-sm text-gray-600">
                        Tất cả sản phẩm đều được kiểm định chất lượng nghiêm ngặt, đảm bảo an toàn cho thú cưng
                    </p>
                </div>

                <!-- Value 2 -->
                <div class="bg-white rounded-lg border border-gray-200 p-6 text-center">
                    <div class="w-12 h-12 bg-blue-100 rounded-lg flex items-center justify-center mx-auto mb-4">
                        <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4.318 6.318a4.5 4.5 0 000 6.364L12 20.364l7.682-7.682a4.5 4.5 0 00-6.364-6.364L12 7.636l-1.318-1.318a4.5 4.5 0 00-6.364 0z" />
                        </svg>
                    </div>
                    <h3 class="text-lg font-semibold text-gray-900 mb-2">Yêu thương trọn vẹn</h3>
                    <p class="text-sm text-gray-600">
                        Chúng tôi đối xử với mỗi thú cưng như chính thú cưng của mình, với tình yêu và sự chăm sóc
                    </p>
                </div>

                <!-- Value 3 -->
                <div class="bg-white rounded-lg border border-gray-200 p-6 text-center">
                    <div class="w-12 h-12 bg-blue-100 rounded-lg flex items-center justify-center mx-auto mb-4">
                        <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z" />
                        </svg>
                    </div>
                    <h3 class="text-lg font-semibold text-gray-900 mb-2">Giao hàng nhanh</h3>
                    <p class="text-sm text-gray-600">
                        Cam kết giao hàng nhanh chóng trong 24-48 giờ, đảm bảo sản phẩm luôn tươi mới
                    </p>
                </div>
            </div>
        </div>

        <!-- Stats Section -->
        <div class="bg-blue-600 rounded-lg p-8 mb-8">
            <div class="grid grid-cols-1 md:grid-cols-4 gap-6 text-center text-white">
                <div>
                    <div class="text-4xl font-semibold mb-2">10+</div>
                    <div class="text-sm text-blue-100">Năm kinh nghiệm</div>
                </div>
                <div>
                    <div class="text-4xl font-semibold mb-2">5000+</div>
                    <div class="text-sm text-blue-100">Khách hàng tin tưởng</div>
                </div>
                <div>
                    <div class="text-4xl font-semibold mb-2">200+</div>
                    <div class="text-sm text-blue-100">Sản phẩm đa dạng</div>
                </div>
                <div>
                    <div class="text-4xl font-semibold mb-2">100%</div>
                    <div class="text-sm text-blue-100">Hài lòng khách hàng</div>
                </div>
            </div>
        </div>

        <!-- Team Section -->
        <div class="mb-8">
            <h2 class="text-2xl font-semibold text-gray-900 mb-6 text-center">Đội ngũ của chúng tôi</h2>
            <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                <!-- Team Member 1 -->
                <div class="bg-white rounded-lg border border-gray-200 p-6 text-center">
                    <div class="w-24 h-24 rounded-full mx-auto mb-4 overflow-hidden">
                        <img src="https://images.unsplash.com/photo-1560250097-0b93528c311a?w=200&h=200&fit=crop"
                             alt="Nguyễn Văn A"
                             class="w-full h-full object-cover" />
                    </div>
                    <h3 class="text-lg font-semibold text-gray-900 mb-1">Nguyễn Văn A</h3>
                    <p class="text-sm text-gray-600 mb-2">Giám đốc điều hành</p>
                    <p class="text-sm text-gray-500">10 năm kinh nghiệm trong ngành thú y</p>
                </div>

                <!-- Team Member 2 -->
                <div class="bg-white rounded-lg border border-gray-200 p-6 text-center">
                    <div class="w-24 h-24 rounded-full mx-auto mb-4 overflow-hidden">
                        <img src="https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=200&h=200&fit=crop"
                             alt="Trần Thị B"
                             class="w-full h-full object-cover" />
                    </div>
                    <h3 class="text-lg font-semibold text-gray-900 mb-1">Trần Thị B</h3>
                    <p class="text-sm text-gray-600 mb-2">Chuyên gia dinh dưỡng</p>
                    <p class="text-sm text-gray-500">Chuyên về dinh dưỡng thú cưng</p>
                </div>

                <!-- Team Member 3 -->
                <div class="bg-white rounded-lg border border-gray-200 p-6 text-center">
                    <div class="w-24 h-24 rounded-full mx-auto mb-4 overflow-hidden">
                        <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200&h=200&fit=crop"
                             alt="Lê Văn C"
                             class="w-full h-full object-cover" />
                    </div>
                    <h3 class="text-lg font-semibold text-gray-900 mb-1">Lê Văn C</h3>
                    <p class="text-sm text-gray-600 mb-2">Trưởng phòng kinh doanh</p>
                    <p class="text-sm text-gray-500">8 năm kinh nghiệm bán hàng</p>
                </div>
            </div>
        </div>

        <!-- CTA Section -->
        <div class="bg-white rounded-lg border border-gray-200 p-8 text-center">
            <h2 class="text-2xl font-semibold text-gray-900 mb-3">Sẵn sàng mua sắm?</h2>
            <p class="text-base text-gray-600 mb-6 max-w-2xl mx-auto">
                Khám phá hàng trăm sản phẩm chất lượng cao dành cho thú cưng của bạn
            </p>
            <div class="flex gap-4 justify-center">
                <a
                    href="${pageContext.request.contextPath}/products"
                    class="bg-blue-600 text-white px-6 py-2 rounded-md hover:bg-blue-700 transition-colors inline-flex items-center gap-2"
                >
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 3h2l.4 2M7 13h10l4-8H5.4M7 13L5.4 5M7 13l-2.293 2.293c-.63.63-.184 1.707.707 1.707H17m0 0a2 2 0 100 4 2 2 0 000-4zm-8 2a2 2 0 11-4 0 2 2 0 014 0z" />
                    </svg>
                    Xem sản phẩm
                </a>
                <a
                    href="${pageContext.request.contextPath}/contact"
                    class="bg-gray-100 text-gray-700 px-6 py-2 rounded-md hover:bg-gray-200 transition-colors inline-flex items-center gap-2"
                >
                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
                    </svg>
                    Liên hệ ngay
                </a>
            </div>
        </div>
    </div>
</main>

<!-- Footer -->
<jsp:include page="/components/Footer.jsp" />

</body>
</html>

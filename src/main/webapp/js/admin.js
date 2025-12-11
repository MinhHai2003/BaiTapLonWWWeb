/**
 * Admin JavaScript Utilities
 * PawFood Admin Panel
 */

// Get context path
const contextPath = window.location.pathname.substring(0, window.location.pathname.indexOf("/", 2)) || '';

// Delete Product
function deleteProduct(productId, productName) {
    if (confirm(`Bạn có chắc chắn muốn xóa sản phẩm "${productName}"?\n\nLưu ý: Chỉ có thể xóa sản phẩm chưa có trong đơn hàng nào.`)) {
        fetch(`${contextPath}/admin/product/delete?id=${productId}`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            }
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                alert(data.message);
                window.location.reload();
            } else {
                alert('Lỗi: ' + data.message);
            }
        })
        .catch(error => {
            alert('Có lỗi xảy ra khi xóa sản phẩm');
            console.error('Error:', error);
        });
    }
}

// Delete Category
function deleteCategory(categoryId, categoryName) {
    if (confirm(`Bạn có chắc chắn muốn xóa loại sản phẩm "${categoryName}"?\n\nLưu ý: Chỉ có thể xóa loại sản phẩm chưa có sản phẩm nào.`)) {
        fetch(`${contextPath}/admin/category/delete?id=${categoryId}`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            }
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                alert(data.message);
                window.location.reload();
            } else {
                alert('Lỗi: ' + data.message);
            }
        })
        .catch(error => {
            alert('Có lỗi xảy ra khi xóa loại sản phẩm');
            console.error('Error:', error);
        });
    }
}

// Delete User
function deleteUser(userId, userEmail) {
    if (confirm(`Bạn có chắc chắn muốn xóa người dùng "${userEmail}"?\n\nLưu ý: Chỉ có thể xóa người dùng chưa từng đặt hàng.`)) {
        fetch(`${contextPath}/admin/user/delete?id=${userId}`, {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded',
            }
        })
        .then(response => response.json())
        .then(data => {
            if (data.success) {
                alert(data.message);
                window.location.reload();
            } else {
                alert('Lỗi: ' + data.message);
            }
        })
        .catch(error => {
            alert('Có lỗi xảy ra khi xóa người dùng');
            console.error('Error:', error);
        });
    }
}

// Format currency
function formatCurrency(amount) {
    return new Intl.NumberFormat('vi-VN', {
        style: 'currency',
        currency: 'VND'
    }).format(amount);
}

// Auto-dismiss success messages
document.addEventListener('DOMContentLoaded', function() {
    const successMessages = document.querySelectorAll('.bg-green-50');
    successMessages.forEach(function(message) {
        setTimeout(function() {
            message.style.transition = 'opacity 0.5s';
            message.style.opacity = '0';
            setTimeout(function() {
                message.remove();
            }, 500);
        }, 5000);
    });
});

// Confirm form submission for critical actions
function confirmAction(message) {
    return confirm(message);
}

// Preview image before upload
function previewImage(input, previewId) {
    if (input.files && input.files[0]) {
        const reader = new FileReader();
        reader.onload = function(e) {
            document.getElementById(previewId).src = e.target.result;
        };
        reader.readAsDataURL(input.files[0]);
    }
}

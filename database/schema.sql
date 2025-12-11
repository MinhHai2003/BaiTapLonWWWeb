-- PawFood Database Schema
-- Tạo database
CREATE DATABASE IF NOT EXISTS pawfood_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE pawfood_db;

-- Bảng categories (Loại sản phẩm)
CREATE TABLE IF NOT EXISTS categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY unique_category_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng products (Sản phẩm)
CREATE TABLE IF NOT EXISTS products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    image_url VARCHAR(500),
    category_id INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id),
    INDEX idx_category_id (category_id),
    INDEX idx_price (price)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng users (Người dùng)
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(100) NOT NULL,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    role ENUM('customer', 'admin') DEFAULT 'customer',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY unique_email (email),
    INDEX idx_role (role)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng orders (Đơn hàng)
CREATE TABLE IF NOT EXISTS orders (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    status ENUM('pending', 'processing', 'completed', 'cancelled') DEFAULT 'pending',
    shipping_address TEXT NOT NULL,
    phone VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id),
    INDEX idx_user_id (user_id),
    INDEX idx_status (status),
    INDEX idx_created_at (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng order_items (Chi tiết đơn hàng)
CREATE TABLE IF NOT EXISTS order_items (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    quantity INT NOT NULL,
    subtotal DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(id),
    INDEX idx_order_id (order_id),
    INDEX idx_product_id (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert dữ liệu mẫu cho categories
INSERT INTO categories (name, description) VALUES
('Thức ăn cho chó', 'Các loại thức ăn dinh dưỡng cho chó mọi lứa tuổi'),
('Thức ăn cho mèo', 'Các loại thức ăn dinh dưỡng cho mèo mọi lứa tuổi'),
('Đồ chơi cho thú cưng', 'Đồ chơi giúp thú cưng vui chơi và rèn luyện'),
('Phụ kiện thú cưng', 'Các loại phụ kiện thiết yếu cho thú cưng'),
('Vệ sinh & Chăm sóc', 'Sản phẩm vệ sinh và chăm sóc cho thú cưng');

-- Insert dữ liệu mẫu cho products
INSERT INTO products (name, description, price, stock_quantity, image_url, category_id) VALUES
('Royal Canin Mini Adult', 'Thức ăn cho chó trưởng thành giống nhỏ, giúp duy trì sức khỏe tối ưu', 450000, 50, '/images/products/royal-canin-mini.jpg', 1),
('Pedigree Adult Complete', 'Thức ăn khô cho chó trưởng thành, bổ sung vitamin và khoáng chất', 350000, 75, '/images/products/pedigree-adult.jpg', 1),
('Me-O Adult Cat Food', 'Thức ăn cho mèo trưởng thành, giàu protein và taurine', 280000, 60, '/images/products/meo-adult.jpg', 2),
('Whiskas Adult Salmon', 'Thức ăn cho mèo vị cá hồi, giàu omega-3', 320000, 45, '/images/products/whiskas-salmon.jpg', 2),
('Kong Classic Dog Toy', 'Đồ chơi cao su bền chắc cho chó, giúp làm sạch răng', 180000, 100, '/images/products/kong-toy.jpg', 3),
('Cat Feather Toy', 'Đồ chơi lông vũ cho mèo, kích thích bản năng săn mồi', 65000, 150, '/images/products/cat-feather.jpg', 3),
('Dog Collar & Leash Set', 'Bộ vòng cổ và dây dắt chó cao cấp, chắc chắn', 250000, 80, '/images/products/dog-collar.jpg', 4),
('Cat Litter Box', 'Khay vệ sinh cho mèo, chống tràn và dễ vệ sinh', 420000, 35, '/images/products/cat-litter-box.jpg', 5),
('Pet Shampoo Natural', 'Sữa tắm thiên nhiên cho thú cưng, không gây kích ứng', 180000, 90, '/images/products/pet-shampoo.jpg', 5),
('Dog Dental Treats', 'Xương gặm sạch răng cho chó, hương vị thịt gà', 120000, 120, '/images/products/dental-treats.jpg', 1);

-- Insert tài khoản admin mặc định (password: admin123)
INSERT INTO users (email, password, full_name, phone, address, role) VALUES
('admin@pawfood.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Quản trị viên', '0901234567', 'Hà Nội', 'admin');

-- Insert một số khách hàng mẫu (password: customer123)
INSERT INTO users (email, password, full_name, phone, address, role) VALUES
('customer1@gmail.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Nguyễn Văn A', '0912345678', '123 Nguyễn Trãi, Hà Nội', 'customer'),
('customer2@gmail.com', '$2a$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Trần Thị B', '0923456789', '456 Lê Lợi, TP.HCM', 'customer');

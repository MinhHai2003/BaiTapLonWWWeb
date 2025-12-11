-- ============================================
-- PAWFOOD DATABASE SCHEMA
-- Website bán đồ ăn cho chó mèo
-- Database: MySQL 8.0+
-- ============================================

-- Xóa database nếu tồn tại và tạo mới
DROP DATABASE IF EXISTS pawfood_db;
CREATE DATABASE pawfood_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE pawfood_db;

-- ============================================
-- TABLE: users
-- Quản lý tài khoản người dùng (guest, customer, admin)
-- ============================================
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    address TEXT,
    role ENUM('guest', 'customer', 'admin') NOT NULL DEFAULT 'customer',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    INDEX idx_email (email),
    INDEX idx_role (role),
    INDEX idx_is_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABLE: categories
-- Quản lý loại sản phẩm (Thức ăn cho chó, Thức ăn cho mèo, Phụ kiện,...)
-- ============================================
CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(255) NOT NULL,
    description TEXT,
    image_url VARCHAR(500),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    INDEX idx_category_name (category_name),
    INDEX idx_is_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABLE: products
-- Quản lý sản phẩm đồ ăn cho chó mèo
-- ============================================
CREATE TABLE products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL CHECK (price >= 0),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    image_url VARCHAR(500),
    weight VARCHAR(50),
    brand VARCHAR(100),
    origin VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE RESTRICT ON UPDATE CASCADE,

    INDEX idx_product_name (product_name),
    INDEX idx_category_id (category_id),
    INDEX idx_price (price),
    INDEX idx_is_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABLE: orders
-- Quản lý đơn hàng trực tuyến
-- ============================================
CREATE TABLE orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10, 2) NOT NULL CHECK (total_amount >= 0),
    status ENUM('pending', 'processing', 'completed', 'cancelled') NOT NULL DEFAULT 'pending',
    shipping_address TEXT NOT NULL,
    shipping_phone VARCHAR(20) NOT NULL,
    recipient_name VARCHAR(255) NOT NULL,
    payment_method ENUM('cod', 'bank_transfer', 'credit_card') DEFAULT 'cod',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE RESTRICT ON UPDATE CASCADE,

    INDEX idx_user_id (user_id),
    INDEX idx_order_date (order_date DESC),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- TABLE: order_details
-- Chi tiết từng sản phẩm trong đơn hàng
-- ============================================
CREATE TABLE order_details (
    order_detail_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10, 2) NOT NULL CHECK (unit_price >= 0),
    subtotal DECIMAL(10, 2) NOT NULL CHECK (subtotal >= 0),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,

    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT ON UPDATE CASCADE,

    INDEX idx_order_id (order_id),
    INDEX idx_product_id (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- SAMPLE DATA - CATEGORIES
-- ============================================
INSERT INTO categories (category_name, description, image_url, is_active) VALUES
('Thức ăn cho chó', 'Các loại thức ăn khô, ướt, snack cho chó mọi lứa tuổi', '/images/categories/dog-food.jpg', TRUE),
('Thức ăn cho mèo', 'Các loại thức ăn khô, ướt, pate cho mèo mọi lứa tuổi', '/images/categories/cat-food.jpg', TRUE),
('Phụ kiện cho chó', 'Vòng cổ, dây dắt, đồ chơi cho chó', '/images/categories/dog-accessories.jpg', TRUE),
('Phụ kiện cho mèo', 'Cát vệ sinh, cây cào móng, đồ chơi cho mèo', '/images/categories/cat-accessories.jpg', TRUE),
('Vitamin và thuốc', 'Thực phẩm chức năng, vitamin, thuốc cho thú cưng', '/images/categories/supplements.jpg', TRUE);

-- ============================================
-- SAMPLE DATA - USERS
-- Password: 123456 (đã hash bằng bcrypt - $2a$10$...)
-- ============================================
INSERT INTO users (email, password, full_name, phone, address, role, is_active) VALUES
('admin@pawfood.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Quản trị viên', '0901234567', '123 Đường ABC, Quận 1, TP.HCM', 'admin', TRUE),
('customer1@gmail.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Nguyễn Văn An', '0912345678', '456 Đường XYZ, Quận 3, TP.HCM', 'customer', TRUE),
('customer2@gmail.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Trần Thị Bình', '0923456789', '789 Đường DEF, Quận 5, TP.HCM', 'customer', TRUE),
('customer3@gmail.com', '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LJZdL17lhWy', 'Lê Hoàng Cường', '0934567890', '321 Đường GHI, Quận 7, TP.HCM', 'customer', TRUE);

-- ============================================
-- SAMPLE DATA - PRODUCTS
-- ============================================
INSERT INTO products (category_id, product_name, description, price, stock_quantity, image_url, weight, brand, origin, is_active) VALUES
-- Thức ăn cho chó
(1, 'Royal Canin Medium Adult', 'Thức ăn khô cho chó trưởng thành giống vừa', 450000, 100, '/images/products/royal-canin-medium.jpg', '3kg', 'Royal Canin', 'Pháp', TRUE),
(1, 'Pedigree Adult Dry', 'Thức ăn khô dinh dưỡng cân đối cho chó trưởng thành', 180000, 150, '/images/products/pedigree-adult.jpg', '1.5kg', 'Pedigree', 'Thái Lan', TRUE),
(1, 'Me-O Gold Puppy', 'Thức ăn cho chó con dưới 12 tháng tuổi', 320000, 80, '/images/products/meo-gold-puppy.jpg', '2kg', 'Me-O', 'Thái Lan', TRUE),
(1, 'SmartHeart Adult Dog Food', 'Thức ăn khô cho chó trưởng thành mọi giống', 220000, 120, '/images/products/smartheart-dog.jpg', '2kg', 'SmartHeart', 'Thái Lan', TRUE),

-- Thức ăn cho mèo
(2, 'Royal Canin Persian Adult', 'Thức ăn khô chuyên biệt cho mèo Ba Tư trưởng thành', 380000, 90, '/images/products/royal-canin-persian.jpg', '2kg', 'Royal Canin', 'Pháp', TRUE),
(2, 'Whiskas Pate Cá Ngừ', 'Pate mèo vị cá ngừ trong nước sốt', 15000, 300, '/images/products/whiskas-pate.jpg', '80g', 'Whiskas', 'Thái Lan', TRUE),
(2, 'Me-O Persian Cat Food', 'Thức ăn khô cho mèo trưởng thành', 280000, 110, '/images/products/meo-persian.jpg', '1.5kg', 'Me-O', 'Thái Lan', TRUE),
(2, 'Catsrang Premium Adult', 'Thức ăn khô cao cấp cho mèo trưởng thành', 350000, 75, '/images/products/catsrang-premium.jpg', '2kg', 'Catsrang', 'Hàn Quốc', TRUE),

-- Phụ kiện cho chó
(3, 'Vòng cổ chó phản quang', 'Vòng cổ an toàn có đèn LED phản quang', 85000, 50, '/images/products/dog-collar-led.jpg', '200g', 'PetSafe', 'Trung Quốc', TRUE),
(3, 'Dây dắt chó tự động', 'Dây dắt tự cuốn dài 5m cho chó dưới 20kg', 150000, 60, '/images/products/retractable-leash.jpg', '300g', 'Flexi', 'Đức', TRUE),
(3, 'Bóng cao su cho chó', 'Đồ chơi bóng cao su an toàn cho chó', 45000, 200, '/images/products/dog-ball.jpg', '100g', 'Kong', 'Mỹ', TRUE),

-- Phụ kiện cho mèo
(4, 'Cát vệ sinh cho mèo Bentonite', 'Cát vệ sinh vón cục hương Baby 10L', 120000, 100, '/images/products/cat-litter.jpg', '10L', 'CatSan', 'Việt Nam', TRUE),
(4, 'Cây cào móng 3 tầng', 'Cây cào móng có nhà và đồ chơi lục lạc', 680000, 30, '/images/products/cat-tree.jpg', '5kg', 'PetTree', 'Trung Quốc', TRUE),
(4, 'Cần câu mèo lông vũ', 'Đồ chơi cần câu có lông vũ cho mèo', 35000, 150, '/images/products/cat-feather-toy.jpg', '50g', 'PetFun', 'Trung Quốc', TRUE),

-- Vitamin và thuốc
(5, 'Vitamin tổng hợp cho chó', 'Viên uống bổ sung vitamin và khoáng chất', 180000, 70, '/images/products/dog-vitamins.jpg', '100 viên', 'NutriPet', 'Mỹ', TRUE),
(5, 'Sữa tắm trị ve rận cho chó', 'Sữa tắm diệt ve rận, bọ chét cho chó', 95000, 120, '/images/products/flea-shampoo.jpg', '500ml', 'BioGroom', 'Mỹ', TRUE);

-- ============================================
-- SAMPLE DATA - ORDERS
-- ============================================
INSERT INTO orders (user_id, order_date, total_amount, status, shipping_address, shipping_phone, recipient_name, payment_method, notes) VALUES
(2, '2025-11-01 10:30:00', 915000, 'completed', '456 Đường XYZ, Quận 3, TP.HCM', '0912345678', 'Nguyễn Văn An', 'cod', 'Giao hàng giờ hành chính'),
(2, '2025-11-05 14:20:00', 565000, 'processing', '456 Đường XYZ, Quận 3, TP.HCM', '0912345678', 'Nguyễn Văn An', 'bank_transfer', NULL),
(3, '2025-11-03 09:15:00', 455000, 'completed', '789 Đường DEF, Quận 5, TP.HCM', '0923456789', 'Trần Thị Bình', 'cod', 'Gọi trước khi giao'),
(4, '2025-11-08 16:45:00', 1200000, 'pending', '321 Đường GHI, Quận 7, TP.HCM', '0934567890', 'Lê Hoàng Cường', 'credit_card', NULL);

-- ============================================
-- SAMPLE DATA - ORDER_DETAILS
-- ============================================
INSERT INTO order_details (order_id, product_id, quantity, unit_price, subtotal) VALUES
-- Order 1 (customer1)
(1, 1, 2, 450000, 900000),
(1, 11, 1, 15000, 15000),

-- Order 2 (customer1)
(2, 3, 1, 320000, 320000),
(2, 7, 1, 280000, 280000),

-- Order 3 (customer2)
(3, 2, 2, 180000, 360000),
(3, 12, 1, 95000, 95000),

-- Order 4 (customer3)
(4, 5, 2, 380000, 760000),
(4, 8, 1, 350000, 350000),
(4, 10, 2, 45000, 90000);

-- ============================================
-- VIEWS - Tạo các view hỗ trợ truy vấn
-- ============================================

-- View: Thông tin đơn hàng đầy đủ
CREATE VIEW v_order_full_info AS
SELECT
    o.order_id,
    o.order_date,
    o.total_amount,
    o.status,
    u.user_id,
    u.email,
    u.full_name,
    o.recipient_name,
    o.shipping_address,
    o.shipping_phone,
    o.payment_method,
    o.notes,
    COUNT(od.order_detail_id) as total_items
FROM orders o
JOIN users u ON o.user_id = u.user_id
LEFT JOIN order_details od ON o.order_id = od.order_id
GROUP BY o.order_id, o.order_date, o.total_amount, o.status, u.user_id, u.email, u.full_name,
         o.recipient_name, o.shipping_address, o.shipping_phone, o.payment_method, o.notes;

-- View: Chi tiết sản phẩm trong đơn hàng
CREATE VIEW v_order_detail_info AS
SELECT
    od.order_detail_id,
    od.order_id,
    p.product_id,
    p.product_name,
    p.image_url,
    c.category_name,
    od.quantity,
    od.unit_price,
    od.subtotal
FROM order_details od
JOIN products p ON od.product_id = p.product_id
JOIN categories c ON p.category_id = c.category_id;

-- View: Thống kê sản phẩm
CREATE VIEW v_product_statistics AS
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.price,
    p.stock_quantity,
    COALESCE(SUM(od.quantity), 0) as total_sold,
    COALESCE(COUNT(DISTINCT od.order_id), 0) as total_orders
FROM products p
JOIN categories c ON p.category_id = c.category_id
LEFT JOIN order_details od ON p.product_id = od.product_id
GROUP BY p.product_id, p.product_name, c.category_name, p.price, p.stock_quantity;

-- ============================================
-- STORED PROCEDURES
-- ============================================

-- Thêm sản phẩm vào giỏ hàng (kiểm tra tồn kho)
DELIMITER //
CREATE PROCEDURE sp_check_product_stock(
    IN p_product_id INT,
    IN p_quantity INT,
    OUT p_is_available BOOLEAN,
    OUT p_message VARCHAR(255)
)
BEGIN
    DECLARE v_stock_quantity INT;

    SELECT stock_quantity INTO v_stock_quantity
    FROM products
    WHERE product_id = p_product_id AND is_active = TRUE;

    IF v_stock_quantity IS NULL THEN
        SET p_is_available = FALSE;
        SET p_message = 'Sản phẩm không tồn tại hoặc đã ngừng bán';
    ELSEIF v_stock_quantity < p_quantity THEN
        SET p_is_available = FALSE;
        SET p_message = CONCAT('Không đủ hàng. Còn lại: ', v_stock_quantity, ' sản phẩm');
    ELSE
        SET p_is_available = TRUE;
        SET p_message = 'Sản phẩm có sẵn';
    END IF;
END //
DELIMITER ;

-- Kiểm tra xem có thể xóa category không
DELIMITER //
CREATE PROCEDURE sp_can_delete_category(
    IN p_category_id INT,
    OUT p_can_delete BOOLEAN,
    OUT p_message VARCHAR(255)
)
BEGIN
    DECLARE v_product_count INT;

    SELECT COUNT(*) INTO v_product_count
    FROM products
    WHERE category_id = p_category_id;

    IF v_product_count > 0 THEN
        SET p_can_delete = FALSE;
        SET p_message = CONCAT('Không thể xóa. Còn ', v_product_count, ' sản phẩm thuộc loại này');
    ELSE
        SET p_can_delete = TRUE;
        SET p_message = 'Có thể xóa loại sản phẩm này';
    END IF;
END //
DELIMITER ;

-- Kiểm tra xem có thể xóa product không
DELIMITER //
CREATE PROCEDURE sp_can_delete_product(
    IN p_product_id INT,
    OUT p_can_delete BOOLEAN,
    OUT p_message VARCHAR(255)
)
BEGIN
    DECLARE v_order_count INT;

    SELECT COUNT(*) INTO v_order_count
    FROM order_details
    WHERE product_id = p_product_id;

    IF v_order_count > 0 THEN
        SET p_can_delete = FALSE;
        SET p_message = CONCAT('Không thể xóa. Sản phẩm đã có trong ', v_order_count, ' đơn hàng');
    ELSE
        SET p_can_delete = TRUE;
        SET p_message = 'Có thể xóa sản phẩm này';
    END IF;
END //
DELIMITER ;

-- Kiểm tra xem có thể xóa user không
DELIMITER //
CREATE PROCEDURE sp_can_delete_user(
    IN p_user_id INT,
    OUT p_can_delete BOOLEAN,
    OUT p_message VARCHAR(255)
)
BEGIN
    DECLARE v_order_count INT;
    DECLARE v_role VARCHAR(20);

    SELECT role INTO v_role
    FROM users
    WHERE user_id = p_user_id;

    IF v_role = 'admin' THEN
        SET p_can_delete = FALSE;
        SET p_message = 'Không thể xóa tài khoản admin';
    ELSE
        SELECT COUNT(*) INTO v_order_count
        FROM orders
        WHERE user_id = p_user_id;

        IF v_order_count > 0 THEN
            SET p_can_delete = FALSE;
            SET p_message = CONCAT('Không thể xóa. Người dùng đã có ', v_order_count, ' đơn hàng');
        ELSE
            SET p_can_delete = TRUE;
            SET p_message = 'Có thể xóa người dùng này';
        END IF;
    END IF;
END //
DELIMITER ;

-- ============================================
-- TRIGGERS
-- ============================================

-- Trigger: Tự động tính subtotal khi thêm/sửa order_details
DELIMITER //
CREATE TRIGGER trg_calculate_subtotal_before_insert
BEFORE INSERT ON order_details
FOR EACH ROW
BEGIN
    SET NEW.subtotal = NEW.quantity * NEW.unit_price;
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER trg_calculate_subtotal_before_update
BEFORE UPDATE ON order_details
FOR EACH ROW
BEGIN
    SET NEW.subtotal = NEW.quantity * NEW.unit_price;
END //
DELIMITER ;

-- Trigger: Cập nhật total_amount của order khi thay đổi order_details
DELIMITER //
CREATE TRIGGER trg_update_order_total_after_insert
AFTER INSERT ON order_details
FOR EACH ROW
BEGIN
    UPDATE orders
    SET total_amount = (
        SELECT COALESCE(SUM(subtotal), 0)
        FROM order_details
        WHERE order_id = NEW.order_id
    )
    WHERE order_id = NEW.order_id;
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER trg_update_order_total_after_update
AFTER UPDATE ON order_details
FOR EACH ROW
BEGIN
    UPDATE orders
    SET total_amount = (
        SELECT COALESCE(SUM(subtotal), 0)
        FROM order_details
        WHERE order_id = NEW.order_id
    )
    WHERE order_id = NEW.order_id;
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER trg_update_order_total_after_delete
AFTER DELETE ON order_details
FOR EACH ROW
BEGIN
    UPDATE orders
    SET total_amount = (
        SELECT COALESCE(SUM(subtotal), 0)
        FROM order_details
        WHERE order_id = OLD.order_id
    )
    WHERE order_id = OLD.order_id;
END //
DELIMITER ;

-- ============================================
-- INDEXES FOR PERFORMANCE
-- ============================================

-- Đã tạo trong CREATE TABLE statements
-- Các index bổ sung nếu cần:
CREATE INDEX idx_products_category_active ON products(category_id, is_active);
CREATE INDEX idx_orders_user_date ON orders(user_id, order_date DESC);
CREATE INDEX idx_order_details_composite ON order_details(order_id, product_id);

-- ============================================
-- GRANT PERMISSIONS (Optional - Tùy môi trường)
-- ============================================

-- Tạo user cho application
-- CREATE USER 'pawfood_app'@'localhost' IDENTIFIED BY 'your_secure_password';
-- GRANT SELECT, INSERT, UPDATE, DELETE ON pawfood_db.* TO 'pawfood_app'@'localhost';
-- FLUSH PRIVILEGES;

-- ============================================
-- END OF SCHEMA
-- ============================================

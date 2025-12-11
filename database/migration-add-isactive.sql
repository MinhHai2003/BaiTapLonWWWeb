-- Migration: Thêm field is_active vào bảng categories và products
-- Date: 2025-11-11
-- Purpose: Hỗ trợ tính năng active/inactive cho categories và products

USE pawfood_db;

-- Thêm column is_active vào bảng categories
ALTER TABLE categories
ADD COLUMN is_active TINYINT(1) NOT NULL DEFAULT 1
COMMENT 'Trạng thái hoạt động: 1=Active, 0=Inactive';

-- Thêm column is_active vào bảng products
ALTER TABLE products
ADD COLUMN is_active TINYINT(1) NOT NULL DEFAULT 1
COMMENT 'Trạng thái hoạt động: 1=Active, 0=Inactive';

-- Thêm index cho performance khi query active items
CREATE INDEX idx_categories_active ON categories(is_active);
CREATE INDEX idx_products_active ON products(is_active);

-- Verify changes
DESCRIBE categories;
DESCRIBE products;

-- Đặt tất cả records hiện tại thành active
UPDATE categories SET is_active = 1;
UPDATE products SET is_active = 1;

SELECT 'Migration completed successfully!' AS status;

-- Công cụ cần dùng: CASE WHEN
-- Đây là cách để viết if/else ngay trong SQL
-- Cho phép tạo ra cột ảo (Xep_Hang) ngay trong SELECT

-- cách xử lý null
-- WHEN total_orders IS NULL THEN 'Chưa có dữ liệu'

SELECT 
    customer_id,
    total_orders,
    CASE 
        WHEN total_orders IS NULL THEN 'Chưa có dữ liệu'
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders >= 100 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Customers;


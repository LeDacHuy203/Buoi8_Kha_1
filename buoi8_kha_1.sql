CREATE DATABASE buoi8_kha_1;
CREATE TABLE order_detail(
    id  SERIAL PRIMARY KEY ,
    order_id INT,
    product_name VARCHAR(100),
    quantity INT,
    unit_price NUMERIC
);

INSERT INTO order_detail(order_id, product_name, quantity, unit_price)
VALUES
    (101, 'Laptop Dell Inspiron', 1, 18500000),
    (101, 'Chuột Logitech M331', 2, 350000),
    (101, 'Bàn phím cơ Akko', 1, 1200000),
    (102, 'Iphone 15 Pro Max', 1, 29000000),
    (102, 'Ốp lưng điện thoại', 2, 250000),
    (102, 'Cường lực màn hình', 1, 150000),
    (103, 'Tai nghe Sony WH-1000XM5', 1, 8500000),
    (103, 'Sạc nhanh 65W', 1, 700000),
    (103, 'Dây cáp Type-C', 3, 200000),
    (104, 'Màn hình LG 27 inch', 2, 5500000),
    (104, 'Webcam Logitech C920', 1, 2200000),
    (105, 'Macbook Air M3', 1, 27000000),
    (105, 'Túi chống sốc laptop', 1, 500000),
    (105, 'Chuột không dây', 1, 450000),
    (106, 'Ổ cứng SSD 1TB', 2, 1800000);


SELECT * FROM order_detail;

--1. Viết một Stored Procedure có tên calculate_order_total(order_id_input INT, OUT total NUMERIC)
-- Tham số order_id_input: mã đơn hàng cần tính
-- Tham số total: tổng giá trị đơn hàng
-- 2.Trong Procedure:
-- -- Viết câu lệnh tính tổng tiền theo order_id
-- -- 3.Gọi Procedure để kiểm tra hoạt động với một order_id cụ thể
    CREATE OR REPLACE PROCEDURE calculate_order_total(
    order_id_input INT,
    OUT total NUMERIC(10,2)
)
LANGUAGE plpgsql
AS $$
    BEGIN
        SELECT sum(od.unit_price*od.quantity) INTO total FROM order_detail od
        WHERE order_id = order_id_input;
    END;
    $$;

DO
$$
    DECLARE
        v_total NUMERIC(10,2);
    BEGIN
        CALL calculate_order_total(102,v_total);
        RAISE NOTICE 'Tong ttien theo id don hang 102 la: %',v_total;
    END;
    $$;

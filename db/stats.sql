USE oz_cafe;

-- ① 주문 수와 매출 합계
SELECT COUNT(*) AS orders, SUM(total) AS sales FROM orders;

-- ② 메뉴별 판매 수
SELECT m.name, COUNT(*) AS sold
FROM order_items oi
JOIN menus m ON oi.menu_id = m.id
GROUP BY m.id, m.name
ORDER BY sold DESC, m.id;

-- ③ 두 번 이상 담긴 메뉴
SELECT m.name, COUNT(*) AS sold
FROM order_items oi
JOIN menus m ON oi.menu_id = m.id
GROUP BY m.id, m.name
HAVING COUNT(*) >= 2;

-- ④ 주문 추가 후 되돌리기
START TRANSACTION;
INSERT INTO orders (id, total, created_at)
  VALUES (3, 9500, '2026-11-15 09:00:00');
INSERT INTO order_items (id, order_id, menu_id)
  VALUES (6, 3, 3), (7, 3, 5);
SELECT COUNT(*) FROM orders;
ROLLBACK;
SELECT COUNT(*) FROM orders;
USE oz_cafe;

SELECT name, price FROM menus WHERE category = '커피';

INSERT INTO menus (id, name, price, category, description) VALUES
  (8, '레몬 마들렌', 3000, '디저트', '레몬 향 버터 마들렌');

UPDATE menus SET price = 3200 WHERE id = 8;
SELECT id, name, price FROM menus WHERE id = 8;

DELETE FROM menus WHERE id = 8;
SELECT COUNT(*) FROM menus;

SELECT m.name, m.price
FROM order_items oi
JOIN menus m ON oi.menu_id = m.id
WHERE oi.order_id = 1;
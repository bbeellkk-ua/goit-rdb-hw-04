-- 3. Перейдіть до бази даних, з якою працювали у темі 3. Напишіть запит за допомогою операторів FROM та INNER JOIN, що об’єднує всі таблиці даних, які ми завантажили з файлів: order_details, orders, customers, products, categories, employees, shippers, suppliers. Для цього ви маєте знайти спільні ключі.
-- Перевірте правильність виконання запиту.
USE hw03;

SELECT
    p.id AS id,
    p.name,
    p.unit,
    p.price,
    sup.name AS supplier,
    cat.name AS category
    FROM products AS p
    INNER JOIN suppliers AS sup ON p.supplier_id = sup.id
    INNER JOIN categories AS cat ON p.category_id = cat.id
    LIMIT 10;

SELECT
    o.id AS id,
    o.date,
    cus.name AS customer,
    CONCAT(emp.last_name, ' ', emp.first_name) AS employee,
    shp.name AS shipper
    FROM orders AS o
    INNER JOIN customers AS cus ON o.customer_id = cus.id
    INNER JOIN employees AS emp ON o.employee_id = emp.employee_id
    INNER JOIN shippers AS shp ON o.shipper_id = shp.id
    LIMIT 10;

SELECT
    o.id AS order_id,
    p.name AS product_name,
    od.quantity AS product_quantity,
    p.price AS product_price,
    od.quantity*p.price AS total_product_price
    FROM order_details AS od
    INNER JOIN orders AS o ON od.order_id = o.id
    INNER JOIN products AS p ON od.product_id = p.id
    ORDER BY 1
    LIMIT 10;

-- 4. Виконайте запити, перелічені нижче.

-- Визначте, скільки рядків ви отримали (за допомогою оператора COUNT).
SELECT
    COUNT(*) AS products
    FROM products AS p
    INNER JOIN suppliers AS sup ON p.supplier_id = sup.id
    INNER JOIN categories AS cat ON p.category_id = cat.id;

SELECT
    COUNT(*) AS orders
    FROM orders AS o
    INNER JOIN customers AS cus ON o.customer_id = cus.id
    INNER JOIN employees AS emp ON o.employee_id = emp.employee_id
    INNER JOIN shippers AS shp ON o.shipper_id = shp.id;

SELECT
    COUNT(*) AS order_details
    FROM order_details AS od
    INNER JOIN orders AS o ON od.order_id = o.id
    INNER JOIN products AS p ON od.product_id = p.id;

-- Змініть декілька операторів INNER на LEFT чи RIGHT. Визначте, що відбувається з кількістю рядків.
-- Чому? Напишіть відповідь у текстовому файлі.
SELECT
    COUNT(*) AS products
    FROM products AS p
    LEFT JOIN suppliers AS sup ON p.supplier_id = sup.id
    RIGHT JOIN categories AS cat ON p.category_id = cat.id;

SELECT
    COUNT(*) AS orders
    FROM orders AS o
    LEFT JOIN customers AS cus ON o.customer_id = cus.id
    LEFT JOIN employees AS emp ON o.employee_id = emp.employee_id
    RIGHT JOIN shippers AS shp ON o.shipper_id = shp.id;

SELECT
    COUNT(*) AS order_details
    FROM order_details AS od
    LEFT JOIN orders AS o ON od.order_id = o.id
    RIGHT JOIN products AS p ON od.product_id = p.id;

-- На основі запита з пункта 3 виконайте наступне:
-- оберіть тільки ті рядки, де employee_id > 3 та ≤ 10.
SELECT
    COUNT(*) AS orders
    FROM orders AS o
    INNER JOIN customers AS cus ON o.customer_id = cus.id
    INNER JOIN employees AS emp ON o.employee_id = emp.employee_id
    INNER JOIN shippers AS shp ON o.shipper_id = shp.id
    WHERE o.employee_id > 3 AND o.employee_id <= 10;

-- Згрупуйте за іменем категорії, порахуйте кількість рядків у групі,
-- середню кількість товару (кількість товару знаходиться в order_details.quantity)
SELECT
    cat.name AS category,
    AVG(od.quantity) AS avg_quantity
    FROM order_details AS od
    INNER JOIN products AS p ON od.product_id = p.id
    INNER JOIN categories AS cat ON p.category_id = cat.id
    GROUP BY 1;

-- Відфільтруйте рядки, де середня кількість товару більша за 21.
SELECT
    cat.name AS category,
    AVG(od.quantity) AS avg_quantity
    FROM order_details AS od
    INNER JOIN products AS p ON od.product_id = p.id
    INNER JOIN categories AS cat ON p.category_id = cat.id
    GROUP BY 1
    HAVING AVG(od.quantity) > 21;

-- Відсортуйте рядки за спаданням кількості рядків.
SELECT
    cat.name AS category,
    AVG(od.quantity) AS avg_quantity,
    COUNT(od.id) as count
    FROM order_details AS od
    INNER JOIN products AS p ON od.product_id = p.id
    INNER JOIN categories AS cat ON p.category_id = cat.id
    GROUP BY 1
    HAVING AVG(od.quantity) > 21
    ORDER BY 3 DESC;

-- Виведіть на екран (оберіть) чотири рядки з пропущеним першим рядком.
SELECT
    cat.name AS category,
    AVG(od.quantity) AS avg_quantity
    FROM order_details AS od
    INNER JOIN products AS p ON od.product_id = p.id
    INNER JOIN categories AS cat ON p.category_id = cat.id
    GROUP BY 1
    HAVING AVG(od.quantity) > 21
    LIMIT 4 OFFSET 1;

# HW04

## Файли
- [csv_dataset](csv_dataset): тека з датасетом в форматі `CSV`
- [init/01_init.sql](init/01_init.sql): файл ініціалізації бази
- [init/02_init.sql](init/02_init.sql): файл для заповнення бази
- [init/03_init.sql](init/03_init.sql): файл для ініціалізації бази з попередньої задачі
- [queries.sql](queries.sql): файл з потрібними SQL запитами
- [docker-compose.yml](docker-compose.yml): файл з налаштуванням віртуального оточення в контейнері для роботи

## Використання

### Запуск
```bash
docker-compose up -d
docker-compose exec -it mysql sh
```

### Підключення до бази
```bash
mysql -u root -D ${MYSQL_DATABASE} -p${MYSQL_ROOT_PASSWORD}
```

### Завершення роботи
```bash
docker-compose down
```

## 1. Створіть базу даних для керування бібліотекою книг згідно зі структурою, наведеною нижче. Використовуйте DDL-команди для створення необхідних таблиць та їх зв'язків.

База створюється автоматично при запуску контейнера, використовуючи `MYSQL_DATABASE` змінну оточнення.

Для ручного створення використовуйте наступний `SQL` запит:
```sql
CREATE DATABASE LibraryManagement;
```

Необхідні DDL команди можуть бути знайдені в [init/01_init.sql](init/01_init.sql).

## 2. Заповніть таблиці простими видуманими тестовими даними. Достатньо одного-двох рядків у кожну таблицю.

Необхідні команди можуть бути знайдені в [init/02_init.sql](init/02_init.sql).

## 3. Перейдіть до бази даних, з якою працювали у темі 3.

Напишіть запит за допомогою операторів FROM та INNER JOIN, що об’єднує всі таблиці даних, які ми завантажили з файлів: `order_details`, `orders`, `customers`, `products`, `categories`, `employees`, `shippers`, `suppliers`. Для цього ви маєте знайти спільні ключі.

Необхідні команди ініціалізації та імпорту можуть бути знайдені в [init/03_init.sql](init/03_init.sql).

Перехід до бази:
```sql
USE hw03;
```

```sql
mysql> SELECT
    ->     p.id AS id,
    ->     p.name,
    ->     p.unit,
    ->     p.price,
    ->     sup.name AS supplier,
    ->     cat.name AS category
    ->     FROM products AS p
    ->     INNER JOIN suppliers AS sup ON p.supplier_id = sup.id
    ->     INNER JOIN categories AS cat ON p.category_id = cat.id
    ->     LIMIT 10;
+----+---------------------------+---------------------+--------+----------------------------+-----------+
| id | name                      | unit                | price  | supplier                   | category  |
+----+---------------------------+---------------------+--------+----------------------------+-----------+
|  1 | Chais                     | 10 boxes x 20 bags  |  18.00 | Exotic Liquid              | Beverages |
|  2 | Chang                     | 24 - 12 oz bottles  |  19.00 | Exotic Liquid              | Beverages |
| 24 | Guarana Fantastica        | 12 - 355 ml cans    |   4.50 | Refrescos Americanas LTDA  | Beverages |
| 34 | Sasquatch Ale             | 24 - 12 oz bottles  |  14.00 | Bigfoot Breweries          | Beverages |
| 35 | Steeleye Stout            | 24 - 12 oz bottles  |  18.00 | Bigfoot Breweries          | Beverages |
| 38 | Cote de Blaye             | 12 - 75 cl bottles  | 263.50 | Aux joyeux ecclesiastiques | Beverages |
| 39 | Chartreuse verte          | 750 cc per bottle   |  18.00 | Aux joyeux ecclesiastiques | Beverages |
| 43 | Ipoh Coffee               | 16 - 500 g tins     |  46.00 | Leka Trading               | Beverages |
| 67 | Laughing Lumberjack Lager | 24 - 12 oz bottles  |  14.00 | Bigfoot Breweries          | Beverages |
| 70 | Outback Lager             | 24 - 355 ml bottles |  15.00 | Pavlova, Ltd.              | Beverages |
+----+---------------------------+---------------------+--------+----------------------------+-----------+
10 rows in set (0.01 sec)
```

```sql
mysql> SELECT
    ->     o.id AS id,
    ->     o.date,
    ->     cus.name AS customer,
    ->     CONCAT(emp.last_name, ' ', emp.first_name) AS employee,
    ->     shp.name AS shipper
    ->     FROM orders AS o
    ->     INNER JOIN customers AS cus ON o.customer_id = cus.id
    ->     INNER JOIN employees AS emp ON o.employee_id = emp.employee_id
    ->     INNER JOIN shippers AS shp ON o.shipper_id = shp.id
    ->     LIMIT 10;
+-------+------------+------------------------+------------------+------------------+
| id    | date       | customer               | employee         | shipper          |
+-------+------------+------------------------+------------------+------------------+
| 10248 | 1996-07-04 | Wilman Kala            | Buchanan Steven  | Federal Shipping |
| 10249 | 1996-07-05 | Tradicao Hipermercados | Suyama Michael   | Speedy Express   |
| 10250 | 1996-07-08 | Hanari Carnes          | Peacock Margaret | United Package   |
| 10251 | 1996-07-08 | Victuailles en stock   | Leverling Janet  | Speedy Express   |
| 10252 | 1996-07-09 | Supremes delices       | Peacock Margaret | United Package   |
| 10253 | 1996-07-10 | Hanari Carnes          | Leverling Janet  | United Package   |
| 10254 | 1996-07-11 | Chop-suey Chinese      | Buchanan Steven  | United Package   |
| 10255 | 1996-07-12 | Richter Supermarkt     | Dodsworth Anne   | Federal Shipping |
| 10256 | 1996-07-15 | Wellington Importadora | Leverling Janet  | United Package   |
| 10257 | 1996-07-16 | HILARIoN-Abastos       | Peacock Margaret | Federal Shipping |
+-------+------------+------------------------+------------------+------------------+
10 rows in set (0.01 sec)
```

```sql
mysql> SELECT
    ->     o.id AS order_id,
    ->     p.name AS product_name,
    ->     od.quantity AS product_quantity,
    ->     p.price AS product_price,
    ->     od.quantity*p.price AS total_product_price
    ->     FROM order_details AS od
    ->     INNER JOIN orders AS o ON od.order_id = o.id
    ->     INNER JOIN products AS p ON od.product_id = p.id
    ->     ORDER BY 1
    ->     LIMIT 10;
+----------+----------------------------------+------------------+---------------+---------------------+
| order_id | product_name                     | product_quantity | product_price | total_product_price |
+----------+----------------------------------+------------------+---------------+---------------------+
|    10248 | Singaporean Hokkien Fried Mee    |               10 |         14.00 |              140.00 |
|    10248 | Queso Cabrales                   |               12 |         21.00 |              252.00 |
|    10248 | Mozzarella di Giovanni           |                5 |         34.80 |              174.00 |
|    10249 | Tofu                             |                9 |         23.25 |              209.25 |
|    10249 | Manjimup Dried Apples            |               40 |         53.00 |             2120.00 |
|    10250 | Jacks New England Clam Chowder   |               10 |          9.65 |               96.50 |
|    10250 | Louisiana Fiery Hot Pepper Sauce |               15 |         21.05 |              315.75 |
|    10250 | Manjimup Dried Apples            |               35 |         53.00 |             1855.00 |
|    10251 | Gustafs Knackebrod               |                6 |         21.00 |              126.00 |
|    10251 | Louisiana Fiery Hot Pepper Sauce |               20 |         21.05 |              421.00 |
+----------+----------------------------------+------------------+---------------+---------------------+
10 rows in set (0.00 sec)
```

## 4. Виконайте запити, перелічені нижче.

Необхідні команди можуть бути знайдені в [queries.sql](queries.sql).
Команді та результати виконання наведені нижче.

### Визначте, скільки рядків ви отримали (за допомогою оператора COUNT).
```sql
mysql> SELECT
    ->     COUNT(*) AS products
    ->     FROM products AS p
    ->     INNER JOIN suppliers AS sup ON p.supplier_id = sup.id
    ->     INNER JOIN categories AS cat ON p.category_id = cat.id;
+----------+
| products |
+----------+
|       77 |
+----------+
1 row in set (0.00 sec)
```

```sql
mysql> SELECT
    ->     COUNT(*) AS orders
    ->     FROM orders AS o
    ->     INNER JOIN customers AS cus ON o.customer_id = cus.id
    ->     INNER JOIN employees AS emp ON o.employee_id = emp.employee_id
    ->     INNER JOIN shippers AS shp ON o.shipper_id = shp.id;
+--------+
| orders |
+--------+
|    196 |
+--------+
1 row in set (0.01 sec)
```

```sql
mysql> SELECT
    ->     COUNT(*) AS order_details
    ->     FROM order_details AS od
    ->     INNER JOIN orders AS o ON od.order_id = o.id
    ->     INNER JOIN products AS p ON od.product_id = p.id;
+---------------+
| order_details |
+---------------+
|           518 |
+---------------+
1 row in set (0.00 sec)
```

### Змініть декілька операторів INNER на LEFT чи RIGHT. Визначте, що відбувається з кількістю рядків. Чому? Напишіть відповідь у текстовому файлі.
```sql
mysql> SELECT
    ->     COUNT(*) AS products
    ->     FROM products AS p
    ->     LEFT JOIN suppliers AS sup ON p.supplier_id = sup.id
    ->     RIGHT JOIN categories AS cat ON p.category_id = cat.id;
+----------+
| products |
+----------+
|       77 |
+----------+
1 row in set (0.00 sec)
```

```sql
mysql> SELECT
    ->     COUNT(*) AS orders
    ->     FROM orders AS o
    ->     LEFT JOIN customers AS cus ON o.customer_id = cus.id
    ->     LEFT JOIN employees AS emp ON o.employee_id = emp.employee_id
    ->     RIGHT JOIN shippers AS shp ON o.shipper_id = shp.id;
+--------+
| orders |
+--------+
|    196 |
+--------+
1 row in set (0.01 sec)
```

```sql
mysql> SELECT
    ->     COUNT(*) AS order_details
    ->     FROM order_details AS od
    ->     LEFT JOIN orders AS o ON od.order_id = o.id
    ->     RIGHT JOIN products AS p ON od.product_id = p.id;
+---------------+
| order_details |
+---------------+
|           518 |
+---------------+
1 row in set (0.02 sec)
```

Ми бачимо ідентичні результати тому що в датасеті не уснує записів, які мають `NULL` значення в стовцях звʼязків, тому зміни типів `JOIN` не змінює результатів.  
Ми би бачили інші результати, якщо мали дані без звʼязків або з неіснуючими посиланнями, що в принципі не можливо, тому що схема даних бази не дозволяє вказувати на неіснуючі записи в інших таблицях або мати `NULL` замість вказівника.

### На основі запита з пункта 3 виконайте наступне: оберіть тільки ті рядки, де employee_id > 3 та ≤ 10.
```sql
mysql> SELECT
    ->     COUNT(*) AS orders
    ->     FROM orders AS o
    ->     INNER JOIN customers AS cus ON o.customer_id = cus.id
    ->     INNER JOIN employees AS emp ON o.employee_id = emp.employee_id
    ->     INNER JOIN shippers AS shp ON o.shipper_id = shp.id
    ->     WHERE o.employee_id > 3 AND o.employee_id <= 10;
+--------+
| orders |
+--------+
|    116 |
+--------+
1 row in set (0.01 sec)
```

### Згрупуйте за іменем категорії, порахуйте кількість рядків у групі, середню кількість товару (кількість товару знаходиться в order_details.quantity)
```sql
mysql> SELECT
    ->     cat.name AS category,
    ->     AVG(od.quantity) AS avg_quantity
    ->     FROM order_details AS od
    ->     INNER JOIN products AS p ON od.product_id = p.id
    ->     INNER JOIN categories AS cat ON p.category_id = cat.id
    ->     GROUP BY 1;
+----------------+--------------+
| category       | avg_quantity |
+----------------+--------------+
| Dairy Products |      26.0100 |
| Grains/Cereals |      21.7143 |
| Produce        |      21.6667 |
| Seafood        |      21.5672 |
| Condiments     |      28.2245 |
| Confections    |      25.1190 |
| Beverages      |      24.6129 |
| Meat/Poultry   |      25.7600 |
+----------------+--------------+
8 rows in set (0.00 sec)
```

### Відфільтруйте рядки, де середня кількість товару більша за 21.
```sql
mysql> SELECT
    ->     cat.name AS category,
    ->     AVG(od.quantity) AS avg_quantity
    ->     FROM order_details AS od
    ->     INNER JOIN products AS p ON od.product_id = p.id
    ->     INNER JOIN categories AS cat ON p.category_id = cat.id
    ->     GROUP BY 1
    ->     HAVING AVG(od.quantity) > 21;
+----------------+--------------+
| category       | avg_quantity |
+----------------+--------------+
| Dairy Products |      26.0100 |
| Grains/Cereals |      21.7143 |
| Produce        |      21.6667 |
| Seafood        |      21.5672 |
| Condiments     |      28.2245 |
| Confections    |      25.1190 |
| Beverages      |      24.6129 |
| Meat/Poultry   |      25.7600 |
+----------------+--------------+
8 rows in set (0.01 sec)
```

### Відсортуйте рядки за спаданням кількості рядків.
```sql
mysql> SELECT
    ->     cat.name AS category,
    ->     AVG(od.quantity) AS avg_quantity,
    ->     COUNT(od.id) as count
    ->     FROM order_details AS od
    ->     INNER JOIN products AS p ON od.product_id = p.id
    ->     INNER JOIN categories AS cat ON p.category_id = cat.id
    ->     GROUP BY 1
    ->     HAVING AVG(od.quantity) > 21
    ->     ORDER BY 3 DESC;
+----------------+--------------+-------+
| category       | avg_quantity | count |
+----------------+--------------+-------+
| Dairy Products |      26.0100 |   100 |
| Beverages      |      24.6129 |    93 |
| Confections    |      25.1190 |    84 |
| Seafood        |      21.5672 |    67 |
| Meat/Poultry   |      25.7600 |    50 |
| Condiments     |      28.2245 |    49 |
| Grains/Cereals |      21.7143 |    42 |
| Produce        |      21.6667 |    33 |
+----------------+--------------+-------+
8 rows in set (0.01 sec)
```

### Виведіть на екран (оберіть) чотири рядки з пропущеним першим рядком.
```sql
mysql> SELECT
    ->     cat.name AS category,
    ->     AVG(od.quantity) AS avg_quantity
    ->     FROM order_details AS od
    ->     INNER JOIN products AS p ON od.product_id = p.id
    ->     INNER JOIN categories AS cat ON p.category_id = cat.id
    ->     GROUP BY 1
    ->     HAVING AVG(od.quantity) > 21
    ->     LIMIT 4 OFFSET 1;
+----------------+--------------+
| category       | avg_quantity |
+----------------+--------------+
| Grains/Cereals |      21.7143 |
| Produce        |      21.6667 |
| Seafood        |      21.5672 |
| Condiments     |      28.2245 |
+----------------+--------------+
4 rows in set (0.00 sec)
```

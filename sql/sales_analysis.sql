mysql --local-infile=1 -u root -p sales_analytics
Enter password: *********
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 15
Server version: 8.4.13 MySQL Community Server - GPL

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> LOAD DATA LOCAL INFILE 'C:/Users/Aaradhy/OneDrive/Desktop/Sales-Performance-Analytics/output/sales_cleaned.csv'
    -> INTO TABLE orders
    -> FIELDS TERMINATED BY ','
    -> OPTIONALLY ENCLOSED BY '"'
    -> LINES TERMINATED BY '\r\n'
    -> IGNORE 1 ROWS
    -> (
    ->     row_id, order_id, order_date, ship_date, ship_mode,
    ->     customer_id, customer_name, segment, country_region,
    ->     city, state_province, postal_code, region, product_id,
    ->     category, sub_category, product_name, sales, quantity,
    ->     discount, profit
    -> );
Query OK, 10194 rows affected (0.24 sec)
Records: 10194  Deleted: 0  Skipped: 0  Warnings: 0

mysql> 
mysql> SELECT COUNT(*) AS total_records FROM orders;
+---------------+
| total_records |
+---------------+
|         10194 |
+---------------+
1 row in set (0.01 sec)

mysql> SELECT * FROM orders LIMIT 5;
+--------+----------------+------------+------------+----------------+-------------+---------------+-------------+----------------+--------------+----------------+-------------+---------+-----------------+-----------------+--------------+--------------------------------------------------------------------------+----------+----------+----------+----------+
| row_id | order_id       | order_date | ship_date  | ship_mode      | customer_id | customer_name | segment     | country_region | city         | state_province | postal_code | region  | product_id      | category        | sub_category | product_name                                                             | sales    | quantity | discount | profit   |
+--------+----------------+------------+------------+----------------+-------------+---------------+-------------+----------------+--------------+----------------+-------------+---------+-----------------+-----------------+--------------+--------------------------------------------------------------------------+----------+----------+----------+----------+
|      1 | US-2023-103800 | 2023-01-03 | 2023-01-07 | Standard Class | DP-13000    | Darren Powers | Consumer    | United States  | Houston      | Texas          | 77095       | Central | OFF-PA-10000174 | Office Supplies | Paper        | Message Book, Wirebound, Four 5 1/2" X 4" Forms/Pg., 200 Dupl. Sets/Book |  16.4480 |        2 |     0.20 |   5.5512 |
|      2 | US-2023-112326 | 2023-01-04 | 2023-01-08 | Standard Class | PO-19195    | Phillina Ober | Home Office | United States  | Naperville   | Illinois       | 60540       | Central | OFF-BI-10004094 | Office Supplies | Binders      | GBC Standard Plastic Binding Systems Combs                               |   3.5400 |        2 |     0.80 |  -5.4870 |
|      3 | US-2023-112326 | 2023-01-04 | 2023-01-08 | Standard Class | PO-19195    | Phillina Ober | Home Office | United States  | Naperville   | Illinois       | 60540       | Central | OFF-LA-10003223 | Office Supplies | Labels       | Avery 508                                                                |  11.7840 |        3 |     0.20 |   4.2717 |
|      4 | US-2023-112326 | 2023-01-04 | 2023-01-08 | Standard Class | PO-19195    | Phillina Ober | Home Office | United States  | Naperville   | Illinois       | 60540       | Central | OFF-ST-10002743 | Office Supplies | Storage      | SAFCO Boltless Steel Shelving                                            | 272.7360 |        3 |     0.20 | -64.7748 |
|      5 | US-2023-141817 | 2023-01-05 | 2023-01-12 | Standard Class | MB-18085    | Mick Brown    | Consumer    | United States  | Philadelphia | Pennsylvania   | 19143       | East    | OFF-AR-10003478 | Office Supplies | Art          | Avery Hi-Liter EverBold Pen Style Fluorescent Highlighters, 4/Pack       |  19.5360 |        3 |     0.20 |   4.8840 |
+--------+----------------+------------+------------+----------------+-------------+---------------+-------------+----------------+--------------+----------------+-------------+---------+-----------------+-----------------+--------------+--------------------------------------------------------------------------+----------+----------+----------+----------+
5 rows in set (0.00 sec)

mysql> SELECT
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(SUM(profit), 2) AS total_profit
    -> FROM orders;
+-------------+--------------+
| total_sales | total_profit |
+-------------+--------------+
|  2326534.35 |    292296.81 |
+-------------+--------------+
1 row in set (0.01 sec)

mysql> SELECT
    ->     category,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(SUM(profit), 2) AS total_profit,
    ->     SUM(quantity) AS total_quantity
    -> FROM orders
    -> GROUP BY category
    -> ORDER BY total_sales DESC;
+-----------------+-------------+--------------+----------------+
| category        | total_sales | total_profit | total_quantity |
+-----------------+-------------+--------------+----------------+
| Technology      |   839893.28 |    146543.38 |           7017 |
| Furniture       |   754747.76 |     19730.00 |           8369 |
| Office Supplies |   731893.31 |    126023.44 |          23268 |
+-----------------+-------------+--------------+----------------+
3 rows in set (0.02 sec)

mysql> SELECT
    ->     sub_category,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(SUM(profit), 2) AS total_profit,
    ->     SUM(quantity) AS total_quantity
    -> FROM orders
    -> GROUP BY sub_category
    -> ORDER BY total_profit ASC;
+--------------+-------------+--------------+----------------+
| sub_category | total_sales | total_profit | total_quantity |
+--------------+-------------+--------------+----------------+
| Tables       |   208020.18 |    -17753.21 |           1261 |
| Bookcases    |   115361.20 |     -3632.07 |            878 |
| Supplies     |    46725.50 |     -1171.39 |            653 |
| Fasteners    |     8532.24 |      2428.64 |            980 |
| Machines     |   189925.03 |      3461.98 |            442 |
| Labels       |    12695.04 |      5572.78 |           1410 |
| Art          |    27659.01 |      6653.20 |           3092 |
| Envelopes    |    16528.36 |      6988.02 |            914 |
| Furnishings  |    95598.13 |     13891.74 |           3799 |
| Appliances   |   108213.19 |     18329.48 |           1750 |
| Storage      |   224644.55 |     21285.11 |           3191 |
| Chairs       |   335768.25 |     27223.53 |           2431 |
| Binders      |   207354.88 |     31426.10 |           6071 |
| Paper        |    79540.54 |     34511.51 |           5207 |
| Accessories  |   167380.32 |     41936.64 |           2976 |
| Phones       |   331842.64 |     45050.83 |           3357 |
| Copiers      |   150745.29 |     56093.94 |            242 |
+--------------+-------------+--------------+----------------+
17 rows in set (0.02 sec)

mysql> SELECT
    ->     region,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(SUM(profit), 2) AS total_profit,
    ->     COUNT(DISTINCT order_id) AS total_orders
    -> FROM orders
    -> GROUP BY region
    -> ORDER BY total_sales DESC;
+---------+-------------+--------------+--------------+
| region  | total_sales | total_profit | total_orders |
+---------+-------------+--------------+--------------+
| West    |   739813.61 |    110798.82 |         1635 |
| East    |   691828.17 |     94883.26 |         1475 |
| Central |   503170.67 |     39865.31 |         1179 |
| South   |   391721.91 |     46749.43 |          822 |
+---------+-------------+--------------+--------------+
4 rows in set (0.03 sec)

mysql> SELECT
    ->     YEAR(order_date) AS year,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(SUM(profit), 2) AS total_profit,
    ->     COUNT(DISTINCT order_id) AS total_orders
    -> FROM orders
    -> GROUP BY YEAR(order_date)
    -> ORDER BY year;
+------+-------------+--------------+--------------+
| year | total_sales | total_profit | total_orders |
+------+-------------+--------------+--------------+
| 2023 |   494040.21 |     51684.30 |          995 |
| 2024 |   472993.03 |     62020.97 |         1053 |
| 2025 |   613933.58 |     82665.20 |         1340 |
| 2026 |   745567.53 |     95926.35 |         1723 |
+------+-------------+--------------+--------------+
4 rows in set (0.03 sec)

mysql> SELECT
    ->     segment,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(SUM(profit), 2) AS total_profit,
    ->     COUNT(DISTINCT order_id) AS total_orders,
    ->     SUM(quantity) AS total_quantity
    -> FROM orders
    -> GROUP BY segment
    -> ORDER BY total_sales DESC;
+-------------+-------------+--------------+--------------+----------------+
| segment     | total_sales | total_profit | total_orders | total_quantity |
+-------------+-------------+--------------+--------------+----------------+
| Consumer    |  1170659.79 |    136371.45 |         2628 |          19844 |
| Corporate   |   715806.13 |     94249.64 |         1552 |          11898 |
| Home Office |   440068.43 |     61675.73 |          931 |           6912 |
+-------------+-------------+--------------+--------------+----------------+
3 rows in set (0.03 sec)

mysql> SELECT
    ->     ship_mode,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(SUM(profit), 2) AS total_profit,
    ->     COUNT(DISTINCT order_id) AS total_orders,
    ->     ROUND(AVG(discount), 2) AS avg_discount
    -> FROM orders
    -> GROUP BY ship_mode
    -> ORDER BY total_sales DESC;
+----------------+-------------+--------------+--------------+--------------+
| ship_mode      | total_sales | total_profit | total_orders | avg_discount |
+----------------+-------------+--------------+--------------+--------------+
| Standard Class |  1378840.55 |    168161.21 |         3068 |         0.16 |
| Second Class   |   466671.11 |     58962.13 |          982 |         0.14 |
| First Class    |   351750.74 |     49012.72 |          795 |         0.16 |
| Same Day       |   129271.96 |     16160.75 |          266 |         0.15 |
+----------------+-------------+--------------+--------------+--------------+
4 rows in set (0.03 sec)

mysql> SELECT
    ->     customer_id,
    ->     customer_name,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(SUM(profit), 2) AS total_profit,
    ->     COUNT(DISTINCT order_id) AS total_orders
    -> FROM orders
    -> GROUP BY customer_id, customer_name
    -> ORDER BY total_sales DESC
    -> LIMIT 10;
+-------------+--------------------+-------------+--------------+--------------+
| customer_id | customer_name      | total_sales | total_profit | total_orders |
+-------------+--------------------+-------------+--------------+--------------+
| SM-20320    | Sean Miller        |    25043.05 |     -1980.74 |            5 |
| TC-20980    | Tamara Chand       |    19052.22 |      8981.32 |            5 |
| RB-19360    | Raymond Buch       |    15117.34 |      6976.10 |            6 |
| TA-21385    | Tom Ashbrook       |    14595.62 |      4703.79 |            4 |
| AB-10105    | Adrian Barton      |    14473.57 |      5444.81 |           10 |
| KL-16645    | Ken Lonsdale       |    14175.23 |       806.86 |           12 |
| SC-20095    | Sanjit Chand       |    14142.33 |      5757.41 |            9 |
| HL-15040    | Hunter Lopez       |    12873.30 |      5622.43 |            6 |
| SE-20110    | Sanjit Engle       |    12209.44 |      2650.68 |           11 |
| CC-12370    | Christopher Conant |    12129.07 |      2177.05 |            5 |
+-------------+--------------------+-------------+--------------+--------------+
10 rows in set (0.03 sec)

mysql> SELECT
    ->     sub_category,
    ->     ROUND(AVG(discount) * 100, 2) AS avg_discount_percent,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(SUM(profit), 2) AS total_profit
    -> FROM orders
    -> GROUP BY sub_category
    -> ORDER BY avg_discount_percent DESC;
+--------------+----------------------+-------------+--------------+
| sub_category | avg_discount_percent | total_sales | total_profit |
+--------------+----------------------+-------------+--------------+
| Binders      |                36.91 |   207354.88 |     31426.10 |
| Machines     |                30.43 |   189925.03 |      3461.98 |
| Tables       |                25.81 |   208020.18 |    -17753.21 |
| Bookcases    |                21.53 |   115361.20 |     -3632.07 |
| Chairs       |                16.92 |   335768.25 |     27223.53 |
| Appliances   |                16.46 |   108213.19 |     18329.48 |
| Copiers      |                15.71 |   150745.29 |     56093.94 |
| Phones       |                15.26 |   331842.64 |     45050.83 |
| Furnishings  |                13.81 |    95598.13 |     13891.74 |
| Envelopes    |                 7.97 |    16528.36 |      6988.02 |
| Fasteners    |                 7.86 |     8532.24 |      2428.64 |
| Accessories  |                 7.85 |   167380.32 |     41936.64 |
| Supplies     |                 7.60 |    46725.50 |     -1171.39 |
| Storage      |                 7.51 |   224644.55 |     21285.11 |
| Paper        |                 7.50 |    79540.54 |     34511.51 |
| Art          |                 7.50 |    27659.01 |      6653.20 |
| Labels       |                 7.09 |    12695.04 |      5572.78 |
+--------------+----------------------+-------------+--------------+
17 rows in set (0.02 sec)

mysql> ^C
mysql> SELECT
    ->     category,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(SUM(profit), 2) AS total_profit,
    ->     ROUND(
    ->         SUM(profit) / SUM(sales) * 100, 2
    ->     ) AS profit_margin_percent
    -> FROM orders
    -> GROUP BY category
    -> ORDER BY profit_margin_percent DESC;
+-----------------+-------------+--------------+-----------------------+
| category        | total_sales | total_profit | profit_margin_percent |
+-----------------+-------------+--------------+-----------------------+
| Technology      |   839893.28 |    146543.38 |                 17.45 |
| Office Supplies |   731893.31 |    126023.44 |                 17.22 |
| Furniture       |   754747.76 |     19730.00 |                  2.61 |
+-----------------+-------------+--------------+-----------------------+
3 rows in set (0.02 sec)

mysql> SELECT
    ->     YEAR(order_date) AS year,
    ->     MONTH(order_date) AS month_number,
    ->     MONTHNAME(order_date) AS month,
    ->     ROUND(SUM(sales), 2) AS total_sales,
    ->     ROUND(SUM(profit), 2) AS total_profit
    -> FROM orders
    -> GROUP BY YEAR(order_date), MONTH(order_date), MONTHNAME(order_date)
    -> ORDER BY year, month_number;
+------+--------------+-----------+-------------+--------------+
| year | month_number | month     | total_sales | total_profit |
+------+--------------+-----------+-------------+--------------+
| 2023 |            1 | January   |    14518.06 |      2539.39 |
| 2023 |            2 | February  |     4519.89 |       862.31 |
| 2023 |            3 | March     |    56933.91 |       693.45 |
| 2023 |            4 | April     |    28295.35 |      3488.84 |
| 2023 |            5 | May       |    26319.77 |      3196.39 |
| 2023 |            6 | June      |    34669.48 |      4999.76 |
| 2023 |            7 | July      |    33946.39 |      -841.48 |
| 2023 |            8 | August    |    28918.34 |      5765.23 |
| 2023 |            9 | September |    82670.43 |      8593.63 |
| 2023 |           10 | October   |    32413.34 |      3469.17 |
| 2023 |           11 | November  |    78826.96 |      9362.96 |
| 2023 |           12 | December  |    72008.31 |      9554.66 |
| 2024 |            1 | January   |    18461.92 |     -3189.80 |
| 2024 |            2 | February  |    11951.41 |      2813.85 |
| 2024 |            3 | March     |    39978.63 |      9930.61 |
| 2024 |            4 | April     |    34195.21 |      4187.50 |
| 2024 |            5 | May       |    30246.95 |      4677.14 |
| 2024 |            6 | June      |    24797.29 |      3335.56 |
| 2024 |            7 | July      |    28765.33 |      3288.65 |
| 2024 |            8 | August    |    37057.00 |      5371.63 |
| 2024 |            9 | September |    64627.05 |      8220.03 |
| 2024 |           10 | October   |    31407.13 |      2817.97 |
| 2024 |           11 | November  |    75972.56 |     12474.79 |
| 2024 |           12 | December  |    75532.56 |      8093.06 |
| 2025 |            1 | January   |    18830.33 |      2916.02 |
| 2025 |            2 | February  |    22978.82 |      5004.58 |
| 2025 |            3 | March     |    53031.07 |      3707.89 |
| 2025 |            4 | April     |    38829.16 |      2991.66 |
| 2025 |            5 | May       |    57042.84 |      8676.70 |
| 2025 |            6 | June      |    40937.15 |      4926.32 |
| 2025 |            7 | July      |    40300.50 |      4559.88 |
| 2025 |            8 | August    |    31716.81 |      2317.50 |
| 2025 |            9 | September |    73521.66 |      9370.10 |
| 2025 |           10 | October   |    59831.00 |     16256.84 |
| 2025 |           11 | November  |    79411.97 |      4011.41 |
| 2025 |           12 | December  |    97502.28 |     17926.30 |
| 2026 |            1 | January   |    44259.21 |      7231.64 |
| 2026 |            2 | February  |    20301.13 |      1613.87 |
| 2026 |            3 | March     |    60728.48 |     15013.09 |
| 2026 |            4 | April     |    36779.04 |       957.53 |
| 2026 |            5 | May       |    45155.48 |      6299.81 |
| 2026 |            6 | June      |    53056.08 |      8246.57 |
| 2026 |            7 | July      |    45989.50 |      7006.50 |
| 2026 |            8 | August    |    64129.76 |      9488.07 |
| 2026 |            9 | September |    88064.53 |     11050.80 |
| 2026 |           10 | October   |    83474.78 |     10670.53 |
| 2026 |           11 | November  |   118454.51 |      9692.10 |
| 2026 |           12 | December  |    85175.03 |      8655.83 |
+------+--------------+-----------+-------------+--------------+
48 rows in set (0.01 sec)

mysql> notepad .\sql\sales_analysis.sql
--------------
C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe  Ver 8.4.13 for Win64 on x86_64 (MySQL Community Server - GPL)

Connection id:          15
Current database:       sales_analytics
Current user:           root@localhost
SSL:                    Cipher in use is TLS_AES_128_GCM_SHA256
Using delimiter:        ;
Server version:         8.4.13 MySQL Community Server - GPL
Protocol version:       10
Connection:             localhost via TCP/IP
Server characterset:    utf8mb4
Db     characterset:    utf8mb4
Client characterset:    cp850
Conn.  characterset:    cp850
TCP port:               3306
Binary data as:         Hexadecimal
Uptime:                 56 min 33 sec

Threads: 2  Questions: 78  Slow queries: 0  Opens: 251  Flush tables: 3  Open tables: 164  Queries per second avg: 0.022
--------------

--------------
C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe  Ver 8.4.13 for Win64 on x86_64 (MySQL Community Server - GPL)

Connection id:          15
Current database:       sales_analytics
Current user:           root@localhost
SSL:                    Cipher in use is TLS_AES_128_GCM_SHA256
Using delimiter:        ;
Server version:         8.4.13 MySQL Community Server - GPL
Protocol version:       10
Connection:             localhost via TCP/IP
Server characterset:    utf8mb4
Db     characterset:    utf8mb4
Client characterset:    cp850
Conn.  characterset:    cp850
TCP port:               3306
Binary data as:         Hexadecimal
Uptime:                 56 min 33 sec

Threads: 2  Questions: 81  Slow queries: 0  Opens: 251  Flush tables: 3  Open tables: 164  Queries per second avg: 0.023
--------------

    -> notepad .\sql\sales_analysis.sql
--------------
C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe  Ver 8.4.13 for Win64 on x86_64 (MySQL Community Server - GPL)

Connection id:          15
Current database:       sales_analytics
Current user:           root@localhost
SSL:                    Cipher in use is TLS_AES_128_GCM_SHA256
Using delimiter:        ;
Server version:         8.4.13 MySQL Community Server - GPL
Protocol version:       10
Connection:             localhost via TCP/IP
Server characterset:    utf8mb4
Db     characterset:    utf8mb4
Client characterset:    cp850
Conn.  characterset:    cp850
TCP port:               3306
Binary data as:         Hexadecimal
Uptime:                 56 min 52 sec

Threads: 2  Questions: 84  Slow queries: 0  Opens: 251  Flush tables: 3  Open tables: 164  Queries per second avg: 0.024
--------------

--------------
C:\Program Files\MySQL\MySQL Server 8.4\bin\mysql.exe  Ver 8.4.13 for Win64 on x86_64 (MySQL Community Server - GPL)

Connection id:          15
Current database:       sales_analytics
Current user:           root@localhost
SSL:                    Cipher in use is TLS_AES_128_GCM_SHA256
Using delimiter:        ;
Server version:         8.4.13 MySQL Community Server - GPL
Protocol version:       10
Connection:             localhost via TCP/IP
Server characterset:    utf8mb4
Db     characterset:    utf8mb4
Client characterset:    cp850
Conn.  characterset:    cp850
TCP port:               3306
Binary data as:         Hexadecimal
Uptime:                 56 min 52 sec

Threads: 2  Questions: 87  Slow queries: 0  Opens: 251  Flush tables: 3  Open tables: 164  Queries per second avg: 0.025
--------------

    -> \c
mysql> exit;
Bye

Step 2: Add your SQL queries
Paste the 10 analysis queries we completed:
1. Category performance
2. Subcategory profitability
3. Regional performance
4. Yearly performance
5. Customer segment
6. Shipping mode
7. Top 10 customers
8. Discount analysis
9. Category profit margin
10. Monthly sales trend
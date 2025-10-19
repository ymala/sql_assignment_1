USE e_commerce_demo;

-- для кожного місяця 24 року починаючи з 2го місяця витягнути клієнтів,
-- які в поточному місяці купували на 20% більше, ніж у попередньому місяці
-- і при цьому вони купляли більше ніж трикратні середні продажі на одного клієнта за цей місяць

EXPLAIN SELECT
            MONTH(s.sale_date) AS sale_month,
            c.name AS customer_name,
            SUM(p.sale_price * s.quantity) AS current_month_sales
        FROM
            Sales s
                JOIN Products p ON s.product_id = p.id
                JOIN Customers c ON s.customer_id = c.id
        WHERE
-- тут неможливо використати індекс, навіть якби він був, бо ми застосовуємо ф-ю
-- і результат порівнюємо із заданим числом
            MONTH(s.sale_date) >= 2 -- Починаємо з Лютого
        GROUP BY
            sale_month, c.name, s.customer_id
        HAVING
-- GROUP BY додає продажі по клієнтах (в рамках кожного місяця)
-- і для кожного рядка цього проміжного результату виконує вкладений селект,
-- більше якого числа має бути сума виручки від кожного клієнта
            SUM(p.sale_price * s.quantity) > (
                SELECT IFNULL(SUM(p_prev.sale_price * s_prev.quantity), 0) * 1.2
                FROM Sales s_prev
                         JOIN Products p_prev ON s_prev.product_id = p_prev.id
                WHERE s_prev.customer_id = s.customer_id
                  AND MONTH(s_prev.sale_date) = sale_month - 1
            )
           AND
-- тут і сум, і каунт, і дістінкт - все для кожного рядка окремо рахуємо..
            SUM(p.sale_price * s.quantity) > (
                SELECT
                    SUM(p_avg.sale_price * s_avg.quantity) / COUNT(DISTINCT s_avg.customer_id) * 3
                FROM Sales s_avg
                         JOIN Products p_avg ON s_avg.product_id = p_avg.id
                WHERE MONTH(s_avg.sale_date) = sale_month
            )
        ORDER BY
            sale_month, current_month_sales DESC;





-- для групування спочатку по клієнту, а потім по даті,
-- щоб перевірити чи купив на 20% більше, ніж того місяця
CREATE INDEX idx_sales_customer_date ON Sales(customer_id, sale_date);

-- для джойну з таблицею Продукти
CREATE INDEX idx_sales_product ON Sales(product_id);

-- для групування продажів по даті, щоб очислити середні продажі
-- по компанії у розрахунку на одного клієнта за місяць
CREATE INDEX idx_sales_date ON Sales(sale_date);

-- видаляємо старий індекс, він не використовувався
DROP INDEX idx_sales_customer_date ON Sales;

-- створюємо новий покриваючий індекс
CREATE INDEX idx_sales_customer_cover ON Sales(customer_id, sale_date, product_id, quantity);



EXPLAIN WITH
-- Один раз рахуємо продажі за місяць для кожного клієнта
MonthlySales AS (
    SELECT
        s.customer_id,
        -- щоб не застосовувати ф-ю, запишемо всі дати як 1ше число
        -- а індекс забезпечить, що дати вже відсортовані
        DATE_FORMAT(s.sale_date, '%Y-%m-01') AS sale_month_date,
        SUM(p.sale_price * s.quantity) AS total_sales
    FROM
        Sales s
            JOIN
        Products p ON s.product_id = p.id
    GROUP BY
        s.customer_id, sale_month_date
),
-- Обчислимо продажі минулого місяця для кожного клієнта
-- за допомогою функції LAG() і попереднього CTE
SalesWithLag AS (
    SELECT
        customer_id,
        sale_month_date,
        total_sales AS current_month_sales,
        LAG(total_sales, 1, 0) OVER (
            PARTITION BY customer_id
            ORDER BY sale_month_date
            ) AS previous_month_sales
    FROM
        MonthlySales
),
-- Один раз рахуємо середні продажі по ринку за кожен місяць
MonthlyAverage AS (
    SELECT
        sale_month_date,
        AVG(total_sales) AS avg_market_sales
    FROM
        MonthlySales
    GROUP BY
        sale_month_date
)
SELECT
    MONTH(sl.sale_month_date) as month,
    c.name AS customer_name,
    sl.current_month_sales,
    sl.previous_month_sales
FROM
    SalesWithLag sl
-- додаємо середнє по ринку (12 рядків)
        JOIN
    MonthlyAverage ma ON sl.sale_month_date = ma.sale_month_date
-- додаємо клієнтів
        JOIN
    Customers c ON sl.customer_id = c.id
WHERE
  -- Беремо починаючи з лютого, бо для січня нема продажів минулого місяця
    sl.sale_month_date >= '2024-02-01'
  AND sl.current_month_sales > (sl.previous_month_sales * 1.2)
  AND sl.current_month_sales > ma.avg_market_sales * 3
ORDER BY
    sl.sale_month_date, sl.current_month_sales DESC;




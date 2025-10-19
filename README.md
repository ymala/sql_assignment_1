**Оптимізована версія 1**  
Загальний час (actual time=38878..**42938** rows=798449 loops=1)  
-> Добре:   
Index lookup on s using idx_sales_product (product_id=p.id)  (cost=2.77 rows=3.17) (actual time=0.0102..0.0109 rows=3 loops=1e+6)  
-> Добре:   
Single-row index lookup on c using PRIMARY (id=sl.customer_id)  (cost=1 rows=1) (actual time=0.00196..0.00198 rows=1 loops=1.49e+6)  
-> Погано:   
Sort: monthlysales.customer_id, monthlysales.sale_month_date  (cost=2.6..2.6 rows=0) (actual time=25129..**25262** rows=2.65e+6 loops=1)  

Зміни:  
DROP INDEX idx_sales_customer_date ON Sales;  
CREATE INDEX idx_sales_customer_cover ON Sales(customer_id, sale_date, product_id, quantity);  

**Оптимізована версія 2**  
Загальний час  (actual time=26149..**29865** rows=59226 loops=1)  
Тепер використовується:  
-> Covering index scan on s using idx_sales_customer_cover  (cost=308890 rows=2.99e+6) (actual time=0.918..481 rows=3e+6 loops=1)  
Сортування залишилось, але завдяки індексу триває не 25, а 12 секунд:  
-> Sort: monthlysales.customer_id, monthlysales.sale_month_date  (cost=2.6..2.6 rows=0) (actual time=12480..**12607** rows=2.65e+6 loops=1)  



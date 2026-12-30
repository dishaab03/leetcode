# Write your MySQL query statement below
select round(avg(order_date=customer_pref_Delivery_date)*100, 2) as immediate_percentage
from Delivery
where (customer_id, order_date) IN (
    SELECT customer_id, MIN(order_date)
    FROM Delivery
    GROUP BY customer_id
);
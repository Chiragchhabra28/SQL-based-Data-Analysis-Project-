                                                #Level 3: Aggregations

USE retail_store;

-- 1. Count the total number of orders placed 

SELECT count(order_id) as Total_Order_Placed FROM orders;

-- 2. Calculate the total revenue collected from all orders 

SELECT round(sum(total_amount))as Total_Sales_Amount FROM orders;

-- 3. Calculate the average order value  

SELECT round(avg(total_amount),2) as Average_order_value from orders;

-- 4. Count the number of customers who have placed at least one order 

SELECT count(distinct(customer_id)) as Total_Customer_Atleast_1_order FROM orders;

-- 5. Find the number of orders placed by each customer

Select customer_id,count(order_id) as total_order from orders
group by customer_id;

-- 6. Find total sales amount made by each customer 

SELECT customer_id,sum(total_amount) as total_amount from orders group by customer_id;

-- 7. List the number of products sold per category 

SELECT products.category,count( order_items.order_id) as Count_Items
from products inner join order_items
on products.product_id=order_items.product_id
group by products.category 
order by count_items desc;
-- 8. Find the average item price per category

SELECT category, round(avg(price)) as Avg_Price from products
group by category;

-- 9. Show number of orders placed per day 

select  dayname(order_date ) as Day_Name, count(order_id) as Order_placed from orders
group by Day_Name
order by Order_placed desc;



-- 10. List total payments received per payment method 

SELECT method,count(payment_id) as _List_ from payments 
group by method 
order by _list_ desc;




SELECT * FROM payments;
SELECT * FROM product_reviews;

#1. Retrieve order details along with the customer name (INNER JOIN) 

select customers.name, orders.order_id,orders.status,orders.total_amount 
from customers inner join orders
on customers.customer_id=orders.customer_id;


#2. Get list of products that have been sold (INNER JOIN with order_items) 

SELECT products.product_id,products.name
from products inner join order_items
on products.product_id=order_items.product_id
group by product_id;

-- 3. List all orders with their payment method (INNER JOIN) 
select orders.order_id,orders.status,orders.total_amount,payments.method
from orders inner join payments
on orders.order_id=payments.order_id;




-- 4. Get list of customers and their orders (LEFT JOIN) 

select customers.name , orders.order_id, orders.order_date,orders.status,total_amount
from customers left join orders
on  customers.customer_id=orders.customer_id;

-- 5. List all products along with order item quantity (LEFT JOIN) 

select p.name,p.category,p.price,p.stock_quantity,o.order_id,o.quantity,o.item_price
from products as p left join order_items as o
on p.product_id=o.product_id;

-- 6. List all payments including those with no matching orders (RIGHT JOIN) 
select  payments.payment_id,payments.order_id,
payments.payment_date,payments.amount_paid,
payments.method,orders.status,orders.total_amount
from orders right join payments
on payments.order_id =orders.order_id;

--  7. Combine data from three tables: customer, order, and payment

select c.customer_id,o.order_id,p.payment_id,
c.name as customer_name, c.email, 
o.order_date,o.status,o.total_amount,
p.payment_date,p.method
from customers c
join orders o
on c.customer_id=o.customer_id
join payments p
on p.order_id = o.order_id 
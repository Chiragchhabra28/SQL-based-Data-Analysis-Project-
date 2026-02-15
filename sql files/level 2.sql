USE Retail_Store;

#LEVEL 2:  Filtering and Formatting 

#1. Retrieve orders where customer information is missing (possibly due to data migration or deletion) 

SELECT * FROM orders where customer_id  not in (select Customer_id from customers);

#2. Display customer names and emails using column aliases for frontend readability 

SELECT name as CUSTOMER_NAME , email as CUSTOMER_EMAIL from customers;

#3. Calculate total value per item ordered by multiplying quantity and item price 
select name as Product_name, price, stock_quantity , (price * stock_quantity)as Total_value from products;

#4 . Combine customer name and phone number in a single column 
Select name as Customer_Name , phone as Phone_number, concat(name,"-",phone) as combined from customers; 

-- 5. Extract only the date part from order timestamps for date-wise reporting 
select order_id, date(order_date) from orders;

-- 6. List products that do not have any stock left 
select * from products where stock_quantity<=0;









 



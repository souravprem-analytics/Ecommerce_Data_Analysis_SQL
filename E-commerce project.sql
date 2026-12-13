create database ecommerce;

use ecommerce;

create table customers(
customer_id varchar(50) primary key,
customer_unique_id varchar(50),
customer_zip_code_prefix int,
customer_city varchar(100),
customer_state varchar(50)
);

create table orders(
order_id varchar(50) primary key,
customer_id varchar(50),
order_status varchar(20),
order_purchase_timestamp datetime,
order_approved_at datetime,
order_delivered_carrier_date datetime,
order_delivered_customer_date datetime,
order_estimated_delivery_date datetime
);

create table order_payments(
order_id varchar(50),
payment_sequential int,
payment_type varchar(30),
payment_installment int,
payment_value decimal(10,2)
);

show databases;

describe customers;

select count(*) from customers;

select (sum(payment_value)) as total_revenue from order_payments;

select count(distinct customer_id) from customers where customer_state like "%sp";

select count(order_id) as total_orders from order_payments;

select count(order_id) from orders where order_status="canceled";

select max(payment_sequential) from order_payments where payment_type="voucher";

select (avg(payment_value)) as average_order_value from order_payments;

select count(order_id) from orders where year(order_purchase) > "2017";

insert into customers(customer_id,customer_unique_id,customer_zip_code,customer_city,customer_state) values
("AAq1","111q",407,"franca","SP");

select payment_type, count(order_id) as transaction_count, sum(payment_value) as total_revenue 
from order_payments group by payment_type order by total_revenue desc;

select payment_installment,sum(payment_value) as Total_Payment from order_payments where payment_type="credit_card" 
group by payment_installment order by payment_installment desc;

select count(a.customer_id) as not_makeorders from customers a 
left join orders b on a.customer_id=b.customer_id where order_id is null;

select year(a.order_purchase) as sales_year, sum(b.payment_value) as Total_Revenue
from orders a inner join order_payments b on a.order_id = b.order_id group by sales_year order by Total_Revenue desc; 

select a.customer_city, sum(c.payment_value) as highest_revenue_cities from customers a inner join orders b
on a.customer_id=b.customer_id inner join order_payments c on b.order_id=c.order_id
group by customer_city order by highest_revenue_cities desc limit 5;

select count(customer_id)  as total_customers
from 
(select a.customer_id from customers a inner join orders b on a.customer_id=b.customer_id
inner join order_payments c on c.order_id=b.order_id
group by a.customer_id 
having sum(c.payment_value) between 0 and 1000) as Total_Customers ;

select count(customer_id)  as total_customers
from 
(select a.customer_id from customers a inner join orders b on a.customer_id=b.customer_id
inner join order_payments c on c.order_id=b.order_id
group by a.customer_id 
having sum(c.payment_value) > 1000) as Total_Customers ;

select
case when payment_value <=100 then "Low value order"
when payment_value <=1000 then "Medium value order"
else "High value order"
end as order_segment,count(order_id) as total_order
from order_payments
group by order_segment
order by total_order desc;






use 25aug;

CREATE TABLE apple_orders_india (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    store_name VARCHAR(50),
    product_name VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10,2),
    total_cost DECIMAL(10,2)
);

INSERT INTO apple_orders_india (store_name, product_name, quantity, unit_price, total_cost)
VALUES
('Apple Store Mumbai', 'iPhone 15', 1, 79999.00, 79999.00),
('Apple Store Delhi', 'MacBook Air', 2, 109999.00, 219998.00),
('Apple Store Bangalore', 'AirPods Pro', 3, 24999.00, 74997.00),
('Apple Store Delhi', 'iPhone 15', 2, 79999.00, 159998.00),
('Apple Store Mumbai', 'AirPods Pro', 1, 24999.00, 24999.00),
('Apple Store Bangalore', 'MacBook Air', 1, 109999.00, 109999.00),
('Apple Store Delhi', 'AirPods Pro', 4, 24999.00, 99996.00),
('Apple Store Mumbai', 'MacBook Air', 3, 109999.00, 329997.00),
('Apple Store Bangalore', 'iPhone 15', 2, 79999.00, 159998.00),
('Apple Store Delhi', 'MacBook Air', 1, 109999.00, 109999.00),
('Apple Store Mumbai', 'AirPods Pro', 2, 24999.00, 49998.00),
('Apple Store Bangalore', 'iPhone 15', 1, 79999.00, 79999.00),
('Apple Store Delhi', 'AirPods Pro', 5, 24999.00, 124995.00),
('Apple Store Mumbai', 'iPhone 15', 3, 79999.00, 239997.00),
('Apple Store Bangalore', 'MacBook Air', 2, 109999.00, 219998.00);

select sum(total_cost),store_name 
from apple_orders_india
group by store_name;

with total_sale_store as (select sum(total_cost),store_name 
from apple_orders_india
group by store_name)
select * from total_sale_store;

with total_sale_store as (select sum(quantity) as ttl_quantity,product_name 
from apple_orders_india
group by product_name)
select * from total_sale_store
order by ttl_quantity desc limit 1;


with total_sale_store as (select store_name,sum(quantity) as ttl_quantity,product_name 
from apple_orders_india
group by store_name,product_name)
select * from total_sale_store
where product_name='iPhone 15'
order by ttl_quantity desc limit 1;

select * from apple_orders_india;
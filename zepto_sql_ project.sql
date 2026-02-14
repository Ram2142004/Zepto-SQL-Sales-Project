drop table if exists zepto;

use zepto

create table zepto(
   sku_id serial primary key,
   category varchar(255),
   name varchar(255) not null,
   Mrp numeric,
   discount_percent numeric,
   available_quantity integer,
   discounted_selling_price numeric,
   weight_in_grms integer,
   out_of_stock boolean,
   quantity integer
);
rollback;
select count (*) from zepto;

select * from zepto
where category is null or
name is null or
Mrp is null or
discount_percent is null or
available_quantity is null or
discounted_selling_price is null or
weight_in_grms is null or
out_of_stock is null or
quantity is null;

select distinct category from zepto
order by category ;

select out_of_stock , count(*) as product_count
from zepto
group by out_of_stock; 

select name, count(sku_id) as number_of_skus
from zepto
group by name
having count(sku_id) > 1
order by number_of_skus desc;

SELECT * 
FROM zepto
WHERE mrp = 0
or discounted_selling_price = 0;

delete from zepto
where Mrp = 0;

update zepto
set
Mrp =Mrp/100.0,
discounted_selling_price = discounted_selling_price/100.0;

show database;

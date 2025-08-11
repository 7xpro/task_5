
-- select * with join 

select * from customers join orders on customers.customer_id=orders.customer_id;

-- select partially with join

select c.customer_id,c.name,c.email,o.order_id,o.totale_amount from customers c join orders o on c.customer_id=o.customer_id;

-- left join

select c.name,o.order_id from customers c left join orders  o on c.CUSTOMER_ID=o.customer_id;


-- right join

select c.name,o.order_id from customers c right join orders o on c.customer_id= o.customer_id;
 

-- union

select * from customers left join orders on customers.CUSTOMER_ID=orders.CUSTOMER_ID
union
select * from customers right join orders on customers.customer_id = orders.customer_id;


-- cross join

select c.name,o.order_id from customers c cross join orders o;

-- self join

select A.name as customer,B.name as seller 
from customers A inner join customers B on A.customer_id =B.customer_id;

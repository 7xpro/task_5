# task_5
joins and table combination

customer table:-

![customer table](https://github.com/user-attachments/assets/bf6037a8-ce6a-4851-af12-abe1ac633839)

order table:- 

![order table](https://github.com/user-attachments/assets/238d4a88-baa2-4720-bcf6-9425789b2d1e)

1. INNER JOIN
Returns only the rows where there is a match in both tables.

        select * from customers join orders on customers.customer_id=orders.customer_id;

📌 Use case: Get orders that have a matching customer.

![select all with join](https://github.com/user-attachments/assets/a3da00b4-3134-4c04-994c-7155ba1ef7f6)


2. LEFT JOIN (or LEFT OUTER JOIN)
Returns all rows from the left table, and the matched rows from the right table.

If there is no match, the right side will have NULL.

    select c.name,o.order_id from customers c left join orders  o on c.CUSTOMER_ID=o.customer_id;

📌 Use case: Get all customers, even if they have no orders.

![left join](https://github.com/user-attachments/assets/859f035e-12a6-4c75-9d1c-f3fd7dbb9293)


3. RIGHT JOIN (or RIGHT OUTER JOIN)
Returns all rows from the right table, and the matched rows from the left table.
If there is no match, the left side will have NULL.

        select c.name,o.order_id from customers c right join orders o on c.customer_id= o.customer_id;

![right join](https://github.com/user-attachments/assets/ae88a062-66e9-4cb2-8c93-b9bd2cbec653)


📌 Use case: Get all orders, even if they are not linked to a customer.

4. FULL JOIN (or FULL OUTER JOIN) ❗
MySQL does not have a direct FULL JOIN, but you can simulate it using UNION of LEFT and RIGHT JOINs.

        select * from customers left join orders on customers.CUSTOMER_ID=orders.CUSTOMER_ID
        union
        select * from customers right join orders on customers.customer_id = orders.customer_id;

📌 Use case: Get all records from both tables, with NULL where there’s no match.
 ![union with left and right joins](https://github.com/user-attachments/assets/72520917-9339-4c8d-899a-73c7ff469390)

 
5. CROSS JOIN
Produces the Cartesian product — every row of the first table is combined with every row of the second table.

        select c.name,o.order_id from customers c cross join orders o;
📌 Use case: Generate all possible customer-product combinations.

![cross join](https://github.com/user-attachments/assets/d8ef1e35-ec57-4b92-bec1-c6baf28e8a5d)

7. SELF JOIN
A table is joined with itself, useful for hierarchical data.

        select A.name as customer,B.name as seller 
        from customers A inner join customers B on A.customer_id =B.customer_id;
   
![self join](https://github.com/user-attachments/assets/cd56641d-06c4-4ea8-b922-93dda82c98a8)

   

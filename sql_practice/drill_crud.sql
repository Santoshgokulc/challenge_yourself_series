update tasks set is_done = true where id = 1;
delete from products where id = 3 returning *;
select user_id count(*) as total_orders from orders group by user_id;
select * from products where price > 10.00 
order by price desc
limit 5 offset 0;
select * from products where name ilike '%Mouse%';
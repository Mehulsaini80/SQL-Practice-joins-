use regex ; 
select * from product ; 
select * from orders ; 


# inner join 
select pd.prod , pd.pname , pd.price , ord.city from product as pd
join orders as ord where pd.prod=ord.productid;  

# inner join 
select pd.prod , pd.pname , pd.price , ord.city from product as pd
inner join orders as ord on pd.prod=ord.productid;  


# left join 
select pd.prod , pd.pname , pd.price , ord.city , ord.productid from product as pd
left join orders as ord on pd.prod=ord.productid;  

select ord.orderid , ord.city ,  ord.productid  , pd.prod , pd.pname,pd.price from product as pd
left join orders as ord on ord.productid=pd.prod;   


# right join
select ord.orderid , ord.city ,  ord.productid  , pd.prod , pd.pname,pd.price from product as pd
right join orders as ord on pd.prod=ord.productid;   


use sakila ; 

select * from actor ;  
select * from film_actor ; 

describe actor ;
desc film_actor ; 

select count(actor_id),count(distinct(actor_id)) from actor ; 

select actor.actor_id , actor.first_name , film_actor.actor_id , film_actor.film_id from actor 
join  film_actor where actor.actor_id = film_actor.actor_id and actor.actor_id=1; 


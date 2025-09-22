#SQL PROJECT

#TASK 3
select * from project.customers
where city = "port jared";
select productname,category from project.products
where category="fruits";

#TASK 4
create table  customer (cust_id varchar (50)  primary key,
name varchar (30) unique, age int not null check(age>18) , gender varchar(20),
city varchar (30) , state varchar (30) ,country varchar (20) );

#TASK 6
select * from project.products;
update project.products
set StockQuantity = 777
where ProductID = "d2a3e556-244b-4a92-a5c9-e68099bd71ff";
set sql_safe_updates=0;

#TASK 7

delete from project.suppliers
where city = "jonathanberg";

#TASK 8

alter table project.reviews
add check (rating >=1 and rating <= 5) ;

alter table project.customers
modify primemember varchar(50)
default "No";
 
 #TASK 9
 
select * from project.orders
where OrderDate > 2024-01-01;

select productid,avg(rating) as avg_rating
from project.reviews
group by productid
having avg (rating)>4; 

select * ,(Quantity*UnitPrice) as totalsales ,
rank()over ( partition by productid order by (Quantity*UnitPrice)desc) as grade
from project.order_details;

#TASK10

select * from project.customers;
         
select a.name,sum(b.orderamount+b.deliveryfee) as amnt_spent,
rank() over(order by sum(b.orderamount+b.deliveryfee) desc)as rank_list
from customers as a
inner join orders as b
on a.customerid=b.customerid
group by a.name;

select customerid,orderamount,deliveryfee,(orderamount+deliveryfee) as spent
from orders where (orderamount+deliveryfee)>5000;

#TASK11

select a.orderid,b.productid,b.quantity,b.unitprice,b.discount,
((quantity*unitprice)-discount) as revenue from orders as a
inner join order_details as b
on a.orderid=b.orderid;

select supplierid,productname,stockquantity from products
where stockquantity>0;

#TASK12

create table categories (
cate_id int primary key,
cate_name varchar(50),
subcate_name varchar(50)); 

select * from project.categories;


#TASK 13

select productname,revenue from
(select a.productname,sum(b.quantity*b.unitprice) as revenue 
from products as a
inner join order_details as b
on a.productid=b.productid
group  by a.productid,a.productname
order by revenue desc limit 3)
as top3product; 

#TASK 14

select city,count(primemember)from customers
group by city;

select distinct a.category,count(b.orderid) from
products as a inner join order_details as b
group by a.category
order by count(b.orderid) desc
limit 3;

#TASK 5

insert into project.products(productID, productname, category,
subcategory, priceperunit, stockquantity, supplierID) values
("23dui90re-yu76-8909-ak4709-987yuta234","cook bakery","bakery",
"sub-bakery-5",45,18,"f345bners-2asd-5cv6-8907-tit456780098"),
("af56tg34-er56-rt34-789tr-dfgtivg56789","plum fruit","fruits",
"sub-fruits-5",120,237,"45187vkms-faf18-ak47-ffgt-bing778fff0"),
("dk34rtyudgfj-rk45-vk18-msd7-kkda908765","red vegetable","vegetables",
"sub-vegetables-5",50,50,"hj6787-4343-oi89-897y-hj887765432");






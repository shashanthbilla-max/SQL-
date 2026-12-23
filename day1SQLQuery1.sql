#DDL CREATE,ALTER,DROP,TRUNCATE
#DML INSERT,UPDATE,DELETE
create database sales;

create database banking;

SELECT name FROM sys.databases;

select name from sys.tables;
use sales;

create table customer(customer_id int,customer_name varchar(30),city_name varchar(30),age int);

insert into customer values(101,'shashi','hyderabad',23),
(102,'varun','rangareddy',21),
(103,'chinnu','medak',20),
(104,'shashanth','vikarabad',25),
(105,'sheshulu','karimnagar',23);

select * from customer;

create table orders(order_id int,customer_id int,order_name varchar(30),order_date date);

insert into orders values(1,101,'laptop','2026-10-04'),
(2,102,'mouse','2026-11-04'),
(3,101,'keyboard','2026-10-04'),
(4,103,'laptop','2026-10-04'),
(5,104,'cpu','2026-09-04'),
(6,105,'printer','2026-09-06');

alter table orders add price int;

update orders set price=50000 where order_id=1;
update orders set price=500 where order_id=2;
update orders set price=2000 where order_id=3;
update orders set price=50000 where order_id=4;
update orders set price=20000 where order_id=5;
update orders set price=5000 where order_id=6;
select * from orders;

create database hello;
create table hel;

drop table hel;
DROP DATABASE hello;

TRUNCATE table customer;

DELETE FROM customer where customer_id=105;

insert into customer values(105,'sheshulu','karimnagar',23);

select * from customer where customer_id=105;

#TCL 
create user employee1 without login;

grant select on customer to employee1;

select * from customer;

revoke select on customer from employee1;


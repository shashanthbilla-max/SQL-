#TCL
use banking;

create table customer(acoount_number int,customer_name varchar(20),balance int);

insert into customer values(101,'shiva',30000),
(102,'shashi',50000),
(103,'varun',340000),
(104,'chinni',500000),
(105,'sheshulu',200000);

select * from customer;

exec sp_rename 'customer.acoount_number','account_number','column';

#commit()
begin transaction;

update customer set balance=balance-2000 where account_number=101;

update customer set balance=balance+2000 where account_number=104;

commit;

#roll back
begin transaction;

update customer set balance=balance+2000 where account_number=104;

rollback;

select * from customer;

#save point

begin transaction;
update customer set balance=balance-50000 where account_number=104;

save transaction sp1;

update customer set balance=balance+50000 where account_number=103;

rollback transaction sp1;

commit;

select * from customer;



































































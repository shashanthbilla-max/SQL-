use practice3;

create table banking(account_id int primary key,customer_name varchar(20));

insert into banking values(101,'shiva'),(102,'shashi'),(103,'tharun'),(104,'raju'),(105,'ugendhar');

select * from banking;

#len()
select len(account_id) from banking;

select len(customer_name) from banking;

select len('shivavattipally') as totallen;

#upper
select upper(customer_name) from banking;

#lower
select lower(customer_name) from  banking;

#rtrim
select rtrim(customer_name) from banking;

select rtrim('sql      ') as sqlserver;

#ltrim
select ltrim(customer_name) from banking;

select ltrim('     sql') as sqlserver;

#trim
select trim('     sql server     ') as sqlserver;


#replace 
select REPLACE('hi shiva how are you?','how','where') as results;

UPDATE banking SET customer_name = REPLACE(customer_name,'raju','rajuu') WHERE account_id=104;

select * from banking;

#stuff

select stuff('helloaa',6,2,'welcome');

update banking set customer_name=STUFF(customer_name,4,3,'shanth') where account_id=102

#substring

select substring('intellipaat',1,6);

update banking set customer_name=substring(customer_name,4,3) where account_id=102

update banking set customer_name='shashanth' where account_id=102

select * from banking;

#concat()

select CONCAT('billa','','shashanth');

#reverse

select REVERSE('sql') as results;

#left

select left('sqlserver',6) as results;

#right

select right('sqlserver',6) as results;

#mathematical functions

alter table banking add balance int;

update banking set balance=100000 where account_id=101;

update banking set balance=200000 where account_id=102;

update banking set balance=-300000 where account_id=103;

update banking set balance=230000.4555 where account_id=104;

update banking set balance=23400000 where account_id=105;

select * from banking;

#abs()

select abs(-4555) as result;

select abs(balance) from banking where account_id=103;

#round()
select round(233.3456,2) as results;

select round(balance,2) from banking;

#ceiling()

select ceiling(233.3456) as results;

#floor()

select floor(233.3456) as results;

#power()

select power(233.3456,2) as results;

#square

select square(16) as results;

#square root

select sqrt(16) as results;

#log10

select log10(10000) as results;

#random variable

select rand() as results;

#date function

#getdate()
select GETDATE() as results;

#SYSDATETIME
select SYSDATETIME() as results;

#dateadd
select dateadd(day,10,'2026-06-24') as results;

#datediff
select datediff(day,'2026-08-18','2026-10-04') as results;

#datename

select DATENAME(month,'2026-06-24') as results;

#datepart
select datepart(month,'2026-06-24') as results;

#day,#month,#year

select day('2026-06-24') as results;

select month('2026-06-24') as results;

select year('2026-06-24') as results;

#eomonth

select eomonth('2026-10-04') as results;

#format

select format(getdate(),'dd-mm-yyyy') as results;

#logical functions 
 select * from banking;

 update banking set balance=300000 where account_id=103;

 #iif
 select customer_name,iif(balance>=150000,'high salary','low salary') from banking;

 alter table banking add status varchar(10);

 update banking set status=iif(balance>200000,'high','low') from banking;

 #case

 select customer_name,
 case
 when balance>=500000 then 'high'
 when balance>=300000 then 'medium'
 else 'low'
 end from banking;

 #choose

 select choose(2,'sql','python','powerbi','server') as results;

 #cast()

 select customer_name,cast(balance as float) as results from banking;


 #convert
 select convert(varchar(20),getdate(),105) as results;


 #null fuctions
 SELECT
    customer_name,
    ISNULL(balance, 0) AS Balance
FROM banking;

select * from banking


#coalesce
SELECT
    account_id,
    customer_name,
    COALESCE(Status, 'Unknown') AS Status
FROM banking;

SELECT
    Account_ID,
    Customer_Name,
    NULLIF(Status, 'low') AS Status
FROM Banking;


#windows functions

SELECT
    account_id,
    customer_name,
    Balance,
    ROW_NUMBER() OVER(ORDER BY balance DESC) AS Row_No
FROM banking;

SELECT
    customer_name,
    balance,
    RANK() OVER(ORDER BY balance DESC) AS Customer_Rank
FROM banking;

SELECT
    customer_name,
    Balance,
    DENSE_RANK() OVER(ORDER BY balance DESC) AS Dense_Rank
FROM banking;

SELECT
    customer_name,
    balance,
    NTILE(3) OVER(ORDER BY balance DESC) AS Customer_Group
FROM banking;

SELECT
    account_id,
    customer_name,
    balance,
    LEAD(balance) OVER(ORDER BY account_id) AS Next_Balance
FROM banking;


SELECT
    account_id,
    customer_name,
    balance,
    LAG(balance) OVER(ORDER BY account_id) AS Previous_Balance
FROM Banking;

SELECT
    account_id,
    customer_name,
    balance,
    status,
    RANK() OVER(
        PARTITION BY status
        ORDER BY balance DESC
    ) AS customer_Rank
FROM banking;


#advanced grouping functions

SELECT
    status,
    SUM(balance) AS Total_Balance
FROM banking
GROUP BY ROLLUP(status);


SELECT
    status,
    customer_name,
    SUM(balance) AS Total_Balance
FROM banking
GROUP BY CUBE(status, customer_name);







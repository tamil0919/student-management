create database manage;
use manage;
create table student(id int primary key,name varchar(100) default "tamil",class varchar(100));
create table subject(sub_id int primary key,sub_name varchar(100));
create table mark(id int primary key,sub_id int , marks int);
insert into student values(1,"tamil","msc"),(2,"selva","bca"),(3,"mani","mca"),(4,"surya","msc"),(5,"vicky","mba");
insert into mark values(1,"048","90"),(2,"077","93"),(3,"020","90"),(4,"089","69"),(5,"086","78");
select 
sum(marks) as total ,
avg(marks)  as avarge
from mark;
select s.id,s.name,s.class,m.marks from student s left join mark m on s.id = m.id
union
select s.id,s.name,s.class,m.marks from student s right join mark m on s.id = m.id;

 select count(*) as fail from mark where marks<70;
 select s.id,s.name,s.class,m.marks,
 case
 when m.marks >=70 then 'pass'
 else 'fail'
 end as result from student s join mark m on s.id=m.id;
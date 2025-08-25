create database db1;
create database if not exists db1;
use db1;

drop database if exists hello;
show databases;
show tables;

set sql_safe_updates = 0;
create table st1 (
	id int primary key,
    name Varchar(50),
    phone int 
);

insert into st1 
values
 (1, "anjali",2390),
 (2,"aman",908093),
 (3,"aditi",04804);
 
 select * from st1;
 
create database xyz;
use xyz;
create table employee(
	id int primary key,
	name varchar(50),
	salary int not null
);

insert into employee
(id,name,salary)
values
(1,"adam",25000),
(2,"bob",30000),
(3,"jack",40000);

select * from employee;
create table temp (
	id int,
    salary int default 25000
);
insert into temp(id)values (101);
select * from temp;

create table student (
	rollno int primary key,
    name varchar(50),
    marks int not null,
    grade varchar(1),
    city varchar(50)
);

insert into student 
(rollno, name, marks,grade,city)
values
(1,"anjali",78,"c","pune"),
(2,"aditi",93,"a","mumbai"),
(3,"aaru",85,"b","mumbai"),
(4,"adam",94,"a","delhi"),
(5,"bob",12,"f","delhi"),
(6,"farah",85,"b","delhi");

update student 
set grade = "O"
where grade = 'a';

update student 
set marks =12 
where rollno = 5;

delete from student 
where marks<30;

update student 
set grade = "b"
where marks between 80 and 90;

select *from student;

select * from student where city not in ("delhi","goa","pune");
select * from student limit 3;
select * from student 
order by marks desc
limit 1 offset 1;

select max(marks) from student;
select count(name) as total_stu from student;
select avg(marks) from student;

select city,avg(marks) from student 
group by city;

select city , avg(marks)
from student
group by city
order by avg(marks) desc;

select grade , count(rollno) 
from student
group by grade
order by grade asc;

select city ,count(rollno)
from student
group by city
having max(marks)>90;

select city 
from student
where grade = 'a'
group by city
having max(marks)>=93
order by city ;


create table dept(
  id int primary key,
  course varchar(50)
);

create table teacher(
	id int primary key,
    name varchar(50),
    dept_id int,
    foreign key (dept_id) references dept(id)
    on update cascade
    on delete cascade
);
drop table teacher;
insert into dept
values
(101,"science"),
(102,"english");

update dept
set id = 103
where id = 102;

select * from dept;

insert into teacher
values
(101,"adam",101),
(102,"bob",102),
(103,"casey",102);

select * from teacher;
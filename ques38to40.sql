use org;
select * from worker;

select worker_id from worker where worker_id not in (select worker_ref_id from bonus);

select * from worker where worker_id <= (select count(worker_id)/2 from worker);

select department,count(worker_id) as dept_count
from worker
group by department
having dept_count<4;

select department,count(worker_id) as noofworker
from worker
group by department;

select * from worker 
where worker_id = (
select max(worker_id) from worker);

select * from worker
where worker_id = 1;

select * from worker
where worker_id = (
select min(worker_id) from worker);

(select * from worker
order by worker_id desc limit 5) order by worker_id asc;

select w.department , w.first_name , w.salary from 
(select max(salary) as maxSal,department from worker group by department)  temp
inner join worker w on temp.department = w.department and temp.maxSal = w.salary ;

select distinct salary from worker w1
where 3>=(
select count(distinct salary)
from worker w2
where w1.salary>=w2.salary)
order by w1.salary asc;

select distinct salary from worker
order by salary asc
limit 3;

select department,sum(salary) as dept_sal
from worker
group by department
order by dept_sal asc;

select first_name , salary
from worker
where salary = (select max(salary)
from worker);

create table pairs(
 A int ,
 B int
 );
insert into pairs 
(A,B) values
(1,2),(2,4),(2,1),(3,2),(4,2),(5,6),(6,5),(7,8);

select lt.* from pairs lt
left join pairs rt
on lt.A = rt.B and lt.B = rt.A
where rt.A is null or lt.A<rt.A;


select * from pairs p1
where not exists (select * from pairs p2 where p1.B =p2.A and p1.A  = p2.B and p1.A>p2.A);

select * from pairs;
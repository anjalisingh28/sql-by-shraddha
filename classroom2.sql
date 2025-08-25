CREATE DATABASE company;
USE company;
CREATE TABLE employee(
id INT PRIMARY KEY,
name VARCHAR(50),
salary INT 
);

INSERT INTO employee 
(id , name , salary)
VALUES
(1,"Adam" , 25000),
(2,"BOB",30000),
(3, "CASEY",40000);

SELECT * FROM employee;

CREATE TABLE temp1(
	id INT,
    name VARCHAR(50),
    age INT ,
    city VARCHAR(20),
     PRIMARY KEY (id)
);

CREATE TABLE emp(
	id int,
    salary int default 24000
);

INSERT INTO emp (id) Values (101);

SELECT * FROM emp;



SELECT * FROM temp1;
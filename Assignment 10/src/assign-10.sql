SET SERVEROUTPUT ON;
SET SERVEROUTPUT OFF;
ALTER TABLE EMP MODIFY emp_salary NUMERIC(7,4));

--1. Write a pl/sql program to get the area of the circle provided the radius is given.

declare
r int;
a float;
begin
r:= &r;
a:= 3.14*r*r;
dbms_output.put_line('Area: '||a);
end;
/

--2. Write a pl/sql program to get the name and salary of specified employee.

CREATE TABLE EMP(
emp_id varchar(5),
emp_name varchar(25),
emp_salary NUMERIC(5,2));
INSERT INTO EMP VALUES('E1','NICK',750);
INSERT INTO EMP VALUES('E2','VIDA',600);
INSERT INTO EMP VALUES('E3','CHIP',650);
INSERT INTO EMP VALUES('E4','XENDAR',505);
INSERT INTO EMP VALUES('E5','MADISON',500);

declare
name varchar(25);
salary NUMERIC(5,2);
begin
select emp_name, emp_salary into name, salary
from emp where emp_id='E1';
dbms_output.put_line('Name: '||name);
dbms_output.put_line('Salary: '||salary);
end;
/

--3. Write a pl/sql program to get the name and salary of specified employee using %type attribute.

declare
name emp.emp_name%type;
salary emp.emp_salary%type;
begin
select emp_name, emp_salary into name, salary
from emp where emp_id='E1';
dbms_output.put_line('Name: '||name);
dbms_output.put_line('Salary: '||salary);
end;
/

--4. Write a PL/SQL program to arrange the number of two variable in such a way that the small number will store in num_small variable and large number will store in num_large variable.

DECLARE
a int;
b int;
num_small int;
num_large int;
BEGIN
a:= &a;
b:=&b;
IF (a>=b) THEN
num_small:=b;
num_large:=a;
ELSE
num_small:=a;
num_large:=b;
END IF;
dbms_output.put_line('Num_small: '||num_small);
dbms_output.put_line('Num_large: '||num_large);
END;
/

--5. Write a pl/sql program Accept Number from a User and display Hello message if the entered number is Positive.

DECLARE
a int;
BEGIN
a:= &a;
IF(a>0)
THEN dbms_output.put_line('Hello');
END IF;
END;
/

--6. Write a pl/sql program to Display Salary of a specified employee increasing by 500 if its salary is more than 3000.

DECLARE
Salary1 Number(6);
ID1 Number;
BEGIN
ID1 := :ID1;
select salary into Salary1 from emp where id = ID1;
DBMS_OUTPUT.PUT_LINE('before increment => '||' '||salary1);
IF salary1 > 3000 THEN salary1 := salary1 + 500;
END IF;
DBMS_OUTPUT.PUT_LINE('after increment =>'||' '||salary1);
END;

DECLARE
name emp.emp_name%type;
salary emp.emp_salary%type;
id emp.emp_id%type := 'E1';
BEGIN
SELECT emp_name,emp_salary INTO name,salary
FROM emp where emp_id= 'E1';
IF (salary > 3000) THEN
salary := salary + 500;
UPDATE emp SET emp_salary = salary where emp_id = 'E1';
dbms_output.put_line(name || ' : '|| salary);
END IF;
END;

--7. Write a pl/sql program to Accept number from a user and find out whether it is Odd or Even.

DECLARE
a int;
r int;
BEGIN
a:= &a;
r:= MOD(a,2);
IF (r=0) THEN dbms_output.put_line('Number is even');
ELSE dbms_output.put_line('Number is odd');
END IF;
END;
/

--8. Write a pl/sql program to accept employee number from a user and increase its salary depends on the current salary as follows.
--Salary Increment
-->= 5000 12.5%; <5000 11%

DECLARE
name emp.emp_name%type;
salary emp.emp_salary%type;
id emp.emp_id%type;
BEGIN
dbms_output.put_line('Enter the id of employee : ');
id:= '&id';
SELECT emp_name,emp_salary INTO name,salary FROM emp where
emp_id=id;
IF (salary<5000) THEN salary := salary*1.11;
ELSE salary := salary*1.125;
END IF;
UPDATE emp SET emp_salary = salary where emp_id = id;
dbms_output.put_line(name ||' : '|| salary);
END;
/

--9. Write a PL/SQL Block to insert add one row in employee table with employee number and name. Display appropriate message using exception handling on duplication entry of employee number.

DECLARE
BEGIN
INSERT INTO emp VALUES('E1','Nishant',7900);
EXCEPTION
WHEN dup_val_on_index THEN
dbms_output.put_line('duplicate data occured');
END;
/

DECLARE
BEGIN
INSERT INTO employee(ID,Name,SALARY) Values (9,'NAME6',9000);
EXCEPTION
WHEN dup_val_on_index THEN
dbms_output.put_line('Duplicate ID not allowed');
END;

--10. Write a pl / sql program by using Iterative Control / Loops to Accept number from a user and find out its factorial.

DECLARE
a int;
b int;
BEGIN
a:=1;
b:=&b;
WHILE(b>0)
LOOP
a:=a*b;
b:=b-1;
END LOOP;
dbms_output.put_line('Factorial: '||a);
END;
/
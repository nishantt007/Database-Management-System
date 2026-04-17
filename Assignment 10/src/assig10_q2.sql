DECLARE
emp_name VARCHAR(15);
emp_salary REAL;

BEGIN
emp_name := 'NISHANT';
emp_salary := '40000';
dbms_output.Put_line('Employee Name = ' || emp_name);
dbms_output.Put_line('Employee Salary = ' || emp_salary);

END;
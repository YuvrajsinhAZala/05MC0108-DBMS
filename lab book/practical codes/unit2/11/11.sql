/*
Write a simple procedure that increases by the salary of employees for the given department no. by percentage inputted by the user using IN parameter. Also handle the exception if inputted department number not found. 
*/

SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

declare
	v_deptno emp.deptno%type;
	v_per number(5);
begin
	v_deptno:=&deptno;
	v_per:=&per;
	pro1(v_deptno,v_per);
end;
/
COMMIT;

SET SERVEROUTPUT OFF
SET VERIFY ON
SET FEEDBACK ON
/*
Write a procedure that search whether the given employee number is present or not in the table if present then print name, salary and department number of that employee. (Use both IN and OUT mode variables) and also Write a PL/SQL block to call the SEARCH_EMP procedure. 
*/

SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

declare

	v_eid emp.eid%type;
	v_ename emp.ename%type;
	v_basicsal emp.basicsal%type;
	v_deptno emp.deptno%type;

begin
	v_eid:=&eid;
	pro2(v_eid,v_ename,v_basicsal,v_deptno);
	dbms_output.put_line('employee name = '||v_ename);
	dbms_output.put_line('employee salary = '||v_basicsal);
	dbms_output.put_line('employee department number = '||v_deptno);

	
end;
/

SET SERVEROUTPUT OFF
SET VERIFY ON
SET FEEDBACK ON
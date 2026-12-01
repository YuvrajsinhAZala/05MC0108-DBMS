/*
Write a procedure that accept employee ID and remove records from employee table. Also create a calling program to call procedure. 
*/

SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

DECLARE
	v_eid emp.eid%type;

BEGIN
	v_eid:=&eid;
	pro3(v_eid);
	
END;
/

SET SERVEROUTPUT OFF
SET VERIFY ON
SET FEEDBACK ON

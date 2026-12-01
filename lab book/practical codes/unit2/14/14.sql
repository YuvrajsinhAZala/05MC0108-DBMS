/*
Write a function that returns the age category of an employee.
Categories:
● Age < 18 → Minor
● 18–60 → Adult
● 60 → Senior
*/

set serveroutput on
set verify off
set feedback off

declare
	v_eid emp.eid%type;
	v_category varchar2(20);
begin
	v_eid:=&eid;
	v_category:=fun1(v_eid);
	dbms_output.put_line(v_eid);
	dbms_output.put_line(v_category);
	

end;
/


set serveroutput off
set verify on
set feedback on
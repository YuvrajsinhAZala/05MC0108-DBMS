create or replace procedure pro1(p_deptno in number , per in number)
is

begin

	update emp set basicsal=basicsal+((basicsal*per)/100) where deptno=p_deptno;
	dbms_output.put_line('Record updated successfully');
end;
/


create or replace procedure pro3(p_eid in number)
is

begin
	delete from emp where eid=p_eid;
	dbms_output.put_line('deleted successfully');
end;
/
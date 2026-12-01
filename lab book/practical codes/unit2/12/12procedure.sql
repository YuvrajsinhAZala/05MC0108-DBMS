create or replace procedure pro2(p_eid in number, p_ename out varchar2, p_basicsal out number , p_deptno out number)

is

begin
	select ename,basicsal,deptno into p_ename,p_basicsal,p_deptno from emp where eid=p_eid;
	dbms_output.put_line('fetched successfully');
end;
/
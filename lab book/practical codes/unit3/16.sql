/*
Write a trigger to insert the existing values of the EMP table into 
NEWEMP table when the record is deleted from EMP table. 
*/

create or replace trigger t1
before delete on emp
for each row

begin
	if deleting then
		insert into newemp values(:old.eid, :old.ename, :old.deptno, :old.deptname, :old.gende, :old.age, :old.basicsal);
	else 
		dbms_output.put_line('not deleting !!!');
	end if;
end;
/


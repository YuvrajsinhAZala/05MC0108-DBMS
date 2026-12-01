/*
Write a trigger to insert the existing values of the EMP table into 
NEWEMP table when the record is updated in EMP table. 
*/

create or replace trigger update1
before update on emp
for each row

begin
	if updating then 
		insert into newemp values(:old.eid, :old.ename, :old.deptno, :old.deptname, :old.gende, :old.age, :old.basicsal);

	else
		dbms_output.put_line('Not updating !!!');
	end if;
end;
/
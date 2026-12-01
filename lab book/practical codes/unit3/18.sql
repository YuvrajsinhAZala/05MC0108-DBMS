/*
Write a trigger to insert the values into the NEWEMP table when the 
records are inserted into the EMP table. 
*/

create or replace trigger t2
before insert on emp
for each row

begin
	if inserting then
		insert into newemp values(:new.eid, :new.ename, :new.deptno, :new.deptname, :new.gende, :new.age, :new.basicsal);

	else 
		dbms_output.put_line('Not inserting !!!');
	end if;
end;
/
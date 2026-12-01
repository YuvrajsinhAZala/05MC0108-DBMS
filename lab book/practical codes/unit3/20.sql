/*
Write a trigger to restrict user form using the table on Sunday. 
*/

set serveroutput on
create or replace trigger tr_holiday_free
before insert or update or delete on emp
for each row

begin
	if trim(to_char(SYSDATE,'Day'))='Sunday' then
		raise_application_error(-20001,'YOU CAN NOT ACCESS DATA ON Sunday');
	end if;
end;
/
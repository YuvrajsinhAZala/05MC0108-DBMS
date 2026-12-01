/*
Write a trigger that restricts the entry of record if salary is greater than 
Rs.50000.
*/

create or replace trigger ressal
before insert on emp
for each row

begin
	if :new.basicsal > 50000 then
		raise_application_error(-20002,'SORRY YOU CAN NOT INSERT RECORD BECAUSE BASIC SALARY IS GREATER THAN 50K.yuvi');
	end if;
end;
/

-- call =   insert into emp(eid,basicsal) values(9,39000);
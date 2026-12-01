/*
Write a trigger that restricts the entry of record if salary is greater than 
Rs.50000.
*/

create or replace trigger ressal1
before insert on emp
for each row
when(new.basicsal > 50000)
begin
	raise_application_error(-20002,'SORRY YOU CAN NOT INSERT RECORD BECAUSE BASIC SALARY IS GREATER THAN 50K.');
end;
/

-- call =   insert into emp(eid,basicsal) values(9,39000);
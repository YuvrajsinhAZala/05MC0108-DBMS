/* Write a PL/SQL block which converts temperature from Celsius to 
Fahrenheit. */


set SERVEROUTPUT on
set VERIFY off
set FEEDBACK off

accept c prompt "enter your choice 1. convert into fehrenheit to celsius 2. convert into celsius to fehrenheit :"

declare
	choice number(10,2);
	fehrenheit number(10,2);
	celsius number(10,2);

begin

	choice:=&c;

	if choice=1 then
			fehrenheit:=&fehrenheit;
			celsius:=(fehrenheit-32)*5/9;
			dbms_output.put_line('celsius : '||celsius);
	else
			celsius:=&celsius;
			fehrenheit:=(celsius*(9/5))+32;
			dbms_output.put_line('fehrenheit : '||fehrenheit);
	end if;
end;
/


set SERVEROUTPUT off
set VERIFY on
set FEEDBACK on
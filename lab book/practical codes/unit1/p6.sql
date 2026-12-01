/* Write a PL/SQL block which accepts measurement in feet and displays it 
in cm, inch and meter. */

set SERVEROUTPUT on
set VERIFY off
set FEEDBACK off

declare
	feet number(10,2);
	cm number(10,2);
	inch number(10,2);
	meter number(10,2);
begin
	feet:=&feet;

	cm:=feet*30.48;
	dbms_output.put_line('Measurement of feet in centimeter:'||cm);

	inch:=feet*12;
	dbms_output.put_line('Measurement of feet in inch:'||inch);

	meter:=feet*0.3048;
	dbms_output.put_line('Measurement of feet in meter:'||meter);

exception
when others then
dbms_output.put_line(sqlerrm);
end;
/


set SERVEROUTPUT off
set VERIFY on
set FEEDBACK on
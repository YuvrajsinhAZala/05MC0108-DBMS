/* Write a PL/SQL block that calculates the simple interest based on given 
principal amount, rate of interest and number of years */


set SERVEROUTPUT on
set VERIFY off
set FEEDBACK off


declare
	si number(10,2);
	p number(10,2);
	r number(10,2);
	n number(10,2);
	fa number(10,2);

begin
	p:=&p;
	r:=&r;
	n:=&n;
	si:=(p*r*n)/100;
	dbms_output.put_line('simple interest : '||si);
	fa:=si+p;
	dbms_output.put_line('final amount : '||fa);	
	
end;
/


set SERVEROUTPUT off
set VERIFY on
set FEEDBACK on
/* Write a PL/SQL block to calculate the square and cube of the given
number  */

set SERVEROUTPUT on
set VERIFY off
set FEEDBACK off

declare
	no number(5);
	sqr number(5);
	cube number(5);
begin

	no:=&num;
	sqr:=(no*no);
	cube:=(no*no*no);

	dbms_output.put_line('squre of given number is :' || sqr);
	dbms_output.put_line('cube of given number is :' || cube);
end;
/

set SERVEROUTPUT off
set VERIFY on
set FEEDBACK on
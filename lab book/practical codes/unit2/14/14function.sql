create or replace function fun1(f_eid in number)
return varchar2
is

	f_category varchar(20);
	f_age emp.age%type;
	
begin

	select age into f_age from emp where eid=f_eid;
	if f_age < 18 then
		f_category:='minor';
		return f_category;
	elsif f_age>=18 and f_age<60 then
		f_category:='adult';
		return f_category;
	else 
		f_category:='senior';
		return f_category;
	end if;

exception
	when no_data_found then
		return 'employee not found';
	when others then
		return 'error';

end;
/
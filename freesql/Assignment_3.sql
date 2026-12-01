/*
Write a PL/SQL program to generate the multiplication table of a
user-entered number using:
 FOR LOOP
 WHILE LOOP
*/

SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

DECLARE
    v_num NUMBER;
    v_i NUMBER := 1;

BEGIN

    v_num := &v_num;

    -- Multiplication Table Using FOR LOOP

    DBMS_OUTPUT.PUT_LINE(' ');
    DBMS_OUTPUT.PUT_LINE('===== USING FOR LOOP =====');

    FOR i IN 1..10 LOOP
        DBMS_OUTPUT.PUT_LINE(v_num || ' x ' || i || ' = ' || (v_num * i));
    END LOOP;


    -- Multiplication Table Using WHILE LOOP

    DBMS_OUTPUT.PUT_LINE(' ');
    DBMS_OUTPUT.PUT_LINE('===== USING WHILE LOOP =====');

    WHILE v_i <= 10 LOOP
        DBMS_OUTPUT.PUT_LINE(v_num || ' x ' || v_i || ' = ' || (v_num * v_i));

        v_i := v_i + 1;
    END LOOP;

END;
/

SET SERVEROUTPUT OFF
SET VERIFY ON
SET FEEDBACK ON
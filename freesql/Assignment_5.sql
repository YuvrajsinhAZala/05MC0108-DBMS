/*
Write a PL/SQL block that accepts three numbers and displays:
 Largest number
 Smallest number
 Average
 Also, check whether all numbers are equal.
*/
SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

DECLARE
    v_num1 NUMBER;
    v_num2 NUMBER;
    v_num3 NUMBER;

    v_largest NUMBER;
    v_smallest NUMBER;
    v_average NUMBER;

BEGIN

    -- Accept three numbers
    v_num1 := &v_num1;
    v_num2 := &v_num2;
    v_num3 := &v_num3;

    -- Find Largest Number
    IF v_num1 >= v_num2 AND v_num1 >= v_num3 THEN
        v_largest := v_num1;
    ELSIF v_num2 >= v_num1 AND v_num2 >= v_num3 THEN
        v_largest := v_num2;
    ELSE
        v_largest := v_num3;
    END IF;

    -- Find Smallest Number
    IF v_num1 <= v_num2 AND v_num1 <= v_num3 THEN
        v_smallest := v_num1;
    ELSIF v_num2 <= v_num1 AND v_num2 <= v_num3 THEN
        v_smallest := v_num2;
    ELSE
        v_smallest := v_num3;
    END IF;

    -- Calculate Average
    v_average := (v_num1 + v_num2 + v_num3) / 3;

    -- Display Result
    DBMS_OUTPUT.PUT_LINE(' ');
    DBMS_OUTPUT.PUT_LINE('====================');
    DBMS_OUTPUT.PUT_LINE('Number 1   : ' || v_num1);
    DBMS_OUTPUT.PUT_LINE('Number 2   : ' || v_num2);
    DBMS_OUTPUT.PUT_LINE('Number 3   : ' || v_num3);
    DBMS_OUTPUT.PUT_LINE('Largest    : ' || v_largest);
    DBMS_OUTPUT.PUT_LINE('Smallest   : ' || v_smallest);
    DBMS_OUTPUT.PUT_LINE('Average    : ' || v_average);

    -- Check whether all numbers are equal
    IF v_num1 = v_num2 AND v_num2 = v_num3 THEN
        DBMS_OUTPUT.PUT_LINE('All numbers are equal.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('All numbers are not equal.');
    END IF;

    DBMS_OUTPUT.PUT_LINE('============================');

END;
/

SET SERVEROUTPUT OFF
SET VERIFY ON
SET FEEDBACK ON
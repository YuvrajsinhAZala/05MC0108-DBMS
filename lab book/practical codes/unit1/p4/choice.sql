SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

ACCEPT choice NUMBER PROMPT 'Enter 1 for FOR LOOP, 2 for LOOP COMMAND, 3 for WHILE LOOP: '

DECLARE
    choice NUMBER := &choice;
    i NUMBER;
    j NUMBER;

BEGIN

    IF choice = 1 THEN

        DBMS_OUTPUT.PUT_LINE('FOR LOOP');

        FOR i IN 1..100 LOOP
            DBMS_OUTPUT.PUT(i || ' ');

            IF MOD(i,10) = 0 THEN
                DBMS_OUTPUT.NEW_LINE;
            END IF;
        END LOOP;

    ELSIF choice = 2 THEN

        DBMS_OUTPUT.PUT_LINE('LOOP COMMAND');

        j := 1;

        LOOP
            DBMS_OUTPUT.PUT(j || ' ');

            IF MOD(j,10) = 0 THEN
                DBMS_OUTPUT.NEW_LINE;
            END IF;

            j := j + 1;

            EXIT WHEN j > 100;
        END LOOP;

    ELSIF choice = 3 THEN

        DBMS_OUTPUT.PUT_LINE('WHILE LOOP');

        i := 1;

        WHILE i <= 100 LOOP
            DBMS_OUTPUT.PUT(i || ' ');

            IF MOD(i,10) = 0 THEN
                DBMS_OUTPUT.NEW_LINE;
            END IF;

            i := i + 1;
        END LOOP;

    ELSE

        DBMS_OUTPUT.PUT_LINE('Invalid Choice');

    END IF;

END;
/

SET SERVEROUTPUT OFF
SET VERIFY ON
SET FEEDBACK ON
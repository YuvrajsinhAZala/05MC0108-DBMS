SET SERVEROUTPUT ON

DECLARE
    i NUMBER;
    j NUMBER;

BEGIN

    DBMS_OUTPUT.PUT_LINE('FOR LOOP');

    FOR i IN 1..100 LOOP
        DBMS_OUTPUT.PUT(i || ' ');

        IF MOD(i,10) = 0 THEN
            DBMS_OUTPUT.NEW_LINE;
        END IF;
    END LOOP;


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


    DBMS_OUTPUT.PUT_LINE('WHILE LOOP');

    i := 1;

    WHILE i <= 100 LOOP
        DBMS_OUTPUT.PUT(i || ' ');

        IF MOD(i,10) = 0 THEN
            DBMS_OUTPUT.NEW_LINE;
        END IF;

        i := i + 1;
    END LOOP;

END;
/
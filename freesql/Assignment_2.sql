/*
Create a STUDENT table and write a PL/SQL block that accepts Roll
Number and:
 Calculates Total
 Percentage
 Assigns Grade
 Displays Pass/Fail status (Pass if all subjects ≥35).
*/

/*

CREATE TABLE STUDENT (
    ROLLNO NUMBER(3) PRIMARY KEY,
    NAME VARCHAR2(30),
    SUB1 NUMBER(5),
    SUB2 NUMBER(5),
    SUB3 NUMBER(5),
    SUB4 NUMBER(5),
    SUB5 NUMBER(5),
    TOTAL NUMBER(5),
    PER NUMBER(5,2),
    GRADE VARCHAR2(5),
    STATUS VARCHAR2(10)
);

SELECT * FROM STUDENT;

INSERT INTO STUDENT
(ROLLNO, NAME, SUB1, SUB2, SUB3, SUB4, SUB5)
VALUES
(101, 'YUVRAJ', 80, 75, 65, 70, 85);

INSERT INTO STUDENT
(ROLLNO, NAME, SUB1, SUB2, SUB3, SUB4, SUB5)
VALUES
(102, 'abc', 60, 55, 70, 45, 65);

INSERT INTO STUDENT
(ROLLNO, NAME, SUB1, SUB2, SUB3, SUB4, SUB5)
VALUES
(103, 'xyz',80, 30, 75, 60, 70);

COMMIT;

*/



SET SERVEROUTPUT ON
SET VERIFY OFF
SET FEEDBACK OFF

DECLARE
    v_rollno NUMBER(3);

    v_name VARCHAR2(30);
    v_sub1 NUMBER(5);
    v_sub2 NUMBER(5);
    v_sub3 NUMBER(5);
    v_sub4 NUMBER(5);
    v_sub5 NUMBER(5);

    v_total NUMBER(5);
    v_per NUMBER(5,2);
    v_grade VARCHAR2(5);
    v_status VARCHAR2(10);

BEGIN

    v_rollno := &v_rollno;

    SELECT name, sub1, sub2, sub3, sub4, sub5
    INTO v_name, v_sub1, v_sub2, v_sub3, v_sub4, v_sub5
    FROM student
    WHERE rollno = v_rollno;

    -- Calculate Total
    v_total := v_sub1 + v_sub2 + v_sub3 + v_sub4 + v_sub5;

    -- Calculate Percentage
    v_per := v_total / 5;

    -- Assign Grade
    IF v_per <= 35 THEN
        v_grade := 'F';
    ELSIF v_per <= 45 THEN
        v_grade := 'E';
    ELSIF v_per <= 65 THEN
        v_grade := 'D';
    ELSIF v_per <= 75 THEN
        v_grade := 'C';
    ELSIF v_per <= 85 THEN
        v_grade := 'B';
    ELSE
        v_grade := 'A';
    END IF;

    -- Check Pass/Fail
    IF v_sub1 >= 35
       AND v_sub2 >= 35
       AND v_sub3 >= 35
       AND v_sub4 >= 35
       AND v_sub5 >= 35 THEN

        v_status := 'PASS';

    ELSE

        v_status := 'FAIL';

    END IF;

    -- Update table
    UPDATE student
    SET total = v_total,
        per = v_per,
        grade = v_grade,
        status = v_status
    WHERE rollno = v_rollno;

    -- Display result
    DBMS_OUTPUT.PUT_LINE('========== STUDENT RESULT ==========');
    DBMS_OUTPUT.PUT_LINE('Roll No    : ' || v_rollno);
    DBMS_OUTPUT.PUT_LINE('Name       : ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Total      : ' || v_total);
    DBMS_OUTPUT.PUT_LINE('Percentage : ' || v_per);
    DBMS_OUTPUT.PUT_LINE('Grade      : ' || v_grade);
    DBMS_OUTPUT.PUT_LINE('Status     : ' || v_status);
    DBMS_OUTPUT.PUT_LINE('====================================');

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Student not found.');

    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);

END;
/

SELECT * FROM STUDENT;
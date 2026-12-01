CREATE OR REPLACE PACKAGE BODY pac1
AS

    PROCEDURE pro1(p_eid IN NUMBER, p_basicsal OUT NUMBER)
    AS
    BEGIN
        SELECT basicsal INTO p_basicsal FROM emp WHERE eid = p_eid;
    END pro1;


    FUNCTION fun1(f_deptno IN NUMBER)
    RETURN NUMBER
    AS
        v_deptno NUMBER;
    BEGIN
        SELECT deptno INTO v_deptno FROM emp WHERE eid = f_deptno;
        RETURN v_deptno;
    END fun1;

END pac1;
/
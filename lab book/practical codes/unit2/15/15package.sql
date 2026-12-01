/*
Write a PACKAGE which includes Package Declaration, Package
Body and call the individual object from the Package.
*/

CREATE OR REPLACE PACKAGE pac1
AS
    PROCEDURE pro1(
        p_eid      IN NUMBER,
        p_basicsal OUT NUMBER
    );

    FUNCTION fun1(
        f_deptno IN NUMBER
    ) RETURN NUMBER;

END pac1;
/
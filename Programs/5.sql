SET SERVEROUTPUT ON;
SET FEEDBACK OFF;
SET VERIFY OFF;

DECLARE
    E       NUMBER(5);
    B       NUMBER(10,2);
    DA      NUMBER(10,2);
    HRA     NUMBER(10,2);
    PF      NUMBER(10,2);
    MEDICAL NUMBER(10,2);
    GROSS   NUMBER(10,2);

BEGIN

    E := &EID;

    SELECT BASICSAL
    INTO B
    FROM EMP
    WHERE EID = E;

    DA := B * 50 / 100;
    HRA := B * 15 / 100;
    MEDICAL := 500;
    PF := B * 10 / 100;

    GROSS := B + DA + HRA + MEDICAL - PF;

    DBMS_OUTPUT.PUT_LINE('Basic Salary = ' || B);
    DBMS_OUTPUT.PUT_LINE('DA = ' || DA);
    DBMS_OUTPUT.PUT_LINE('HRA = ' || HRA);
    DBMS_OUTPUT.PUT_LINE('Medical = ' || MEDICAL);
    DBMS_OUTPUT.PUT_LINE('PF = ' || PF);
    DBMS_OUTPUT.PUT_LINE('Gross Salary = ' || GROSS);

END;
/
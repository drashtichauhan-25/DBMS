/*Write a procedure that search whether the given employee number is 
present or not in the table if present then print name, salary and 
department number of that employee. (Use both IN and OUT mode 
variables) and Write a PL/SQL block to call the SEARCH_EMP procedure.*/ 
 
SET SERVEROUTPUT ON; 
CREATE OR REPLACE PROCEDURE SEARCH_EMP 
( 
    P_EID IN NUMBER, 
    P_NAME OUT VARCHAR2, 
    P_SAL OUT NUMBER, 
    P_DEPTNO OUT NUMBER 
) 
IS 
BEGIN 
    SELECT ENAME, BASICSAL, DEPTNO 
    INTO P_NAME, P_SAL, P_DEPTNO 
    FROM EMPLOYEE 
    WHERE EID = P_EID; 
 
    DBMS_OUTPUT.PUT_LINE('EMPLOYEE FOUND'); 
    DBMS_OUTPUT.PUT_LINE('NAME: ' || P_NAME); 
    DBMS_OUTPUT.PUT_LINE('SALARY: ' || P_SAL); 

    DBMS_OUTPUT.PUT_LINE('DEPARTMENT NO: ' || P_DEPTNO); 
 
EXCEPTION 
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('EMPLOYEE NOT FOUND'); 
END; 
/ 
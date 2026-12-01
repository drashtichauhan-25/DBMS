
SET SERVEROUTPUT ON;
SET VERIFY OFF;

DECLARE
    V_EID NUMBER(5);

BEGIN

    V_EID := &EID;

    DELETE FROM EMP
    WHERE EID = V_EID;

    IF SQL%ROWCOUNT > 0 THEN
        DBMS_OUTPUT.PUT_LINE('Employee record deleted successfully.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Employee ID not found.');
    END IF;

    COMMIT;

END;
/
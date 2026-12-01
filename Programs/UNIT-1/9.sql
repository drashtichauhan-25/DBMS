/* Write a PL/SQL block that calculates the simple interest based on given
principal amount, rate of interest and number of years. */

SET SERVEROUTPUT ON;
SET VERIFY OFF;
SET FEEDBACK OFF;

DECLARE
    principal      NUMBER(7,2);
    rate           NUMBER(7,2);
    years          NUMBER(7,2);
    SIM_INT        NUMBER(7,2);
    FINAL_AMOUNT   NUMBER(7,2);

BEGIN

    principal := &principal;
    rate := &rate;
    years := &years;

    SIM_INT := (principal * rate * years) / 100;
    FINAL_AMOUNT := principal + SIM_INT;

    DBMS_OUTPUT.PUT_LINE('================================');
    DBMS_OUTPUT.PUT_LINE('Basic Information:');
    DBMS_OUTPUT.PUT_LINE('================================');

    DBMS_OUTPUT.PUT_LINE('AMOUNT IS: ' || principal);
    DBMS_OUTPUT.PUT_LINE('RATE IS: ' || rate);
    DBMS_OUTPUT.PUT_LINE('YEAR IS: ' || years);

    DBMS_OUTPUT.PUT_LINE('================================');
    DBMS_OUTPUT.PUT_LINE('SIMPLE INTEREST');
    DBMS_OUTPUT.PUT_LINE('================================');

    DBMS_OUTPUT.PUT_LINE('Simple Interest Amount Is: ' || SIM_INT);
    DBMS_OUTPUT.PUT_LINE('Final Amount Is: ' || FINAL_AMOUNT);

END;
/

SET SERVEROUTPUT OFF;
SET VERIFY ON;
SET FEEDBACK ON;
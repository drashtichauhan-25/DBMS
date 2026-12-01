/* Write a PL/SQL block which converts temperature
from Celsius to Fahrenheit and Fahrenheit to Celsius. */

SET SERVEROUTPUT ON;
SET VERIFY OFF;
SET FEEDBACK OFF;

DECLARE
    CELSIUS    NUMBER(7,2);
    FAHRENHEIT NUMBER(7,2);
    CHOICE     NUMBER(3);

BEGIN

    DBMS_OUTPUT.PUT_LINE('1. CHOICE 1 FOR CELSIUS TO FAHRENHEIT');
    DBMS_OUTPUT.PUT_LINE('2. CHOICE 2 FOR FAHRENHEIT TO CELSIUS');

    CHOICE := &CHOICE;

    IF CHOICE = 1 THEN

        CELSIUS := &CELSIUS;
        FAHRENHEIT := (CELSIUS * 9/5) + 32;

        DBMS_OUTPUT.PUT_LINE('Celsius    = ' || CELSIUS);
        DBMS_OUTPUT.PUT_LINE('Fahrenheit = ' || FAHRENHEIT);

    ELSIF CHOICE = 2 THEN

        FAHRENHEIT := &FAHRENHEIT;
        CELSIUS := (FAHRENHEIT - 32) * 5/9;

        DBMS_OUTPUT.PUT_LINE('Fahrenheit = ' || FAHRENHEIT);
        DBMS_OUTPUT.PUT_LINE('Celsius    = ' || CELSIUS);

    ELSE

        DBMS_OUTPUT.PUT_LINE('INVALID CHOICE');

    END IF;

END;
/

SET SERVEROUTPUT OFF;
SET VERIFY ON;
SET FEEDBACK ON;
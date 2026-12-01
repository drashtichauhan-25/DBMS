/*Write a program that prints value 1 to 100 numbers using FOR LOOP.*/

SET SERVEROUTPUT ON;
BEGIN
    FOR I IN 1..100 LOOP
        DBMS_OUTPUT.PUT_LINE(I);
    END LOOP;
END;
/


SET SERVEROUTPUT OFF;
/*Write a program that prints value 1 to 100 number using WHILE LOOP
Command */


SET SERVEROUTPUT ON;
DECLARE
    
I NUMBER := 1;

BEGIN
    WHILE I <= 100 LOOP
        		DBMS_OUTPUT.PUT_LINE(I);
        		I := I + 1;
    	     END LOOP;
END;
/


SET SERVEROUTPUT OFF;
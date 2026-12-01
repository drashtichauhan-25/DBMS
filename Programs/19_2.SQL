/* Write a trigger that restricts the entry of record if salary is greater than 
Rs.50000. */

CREATE TRIGGER TGR_SAL_WHEN
BEFORE INSERT OR DELETE OR UPDATE  ON EMP
FOR EACH ROW

WHEN(NEW.BASICSAL>50000)


BEGIN

	
	RAISE_APPLICATION_ERROR(-20421,' SALARY MUST BE MORE THEN 50000');

	

END;
/

	
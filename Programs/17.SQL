/* Write a trigger to insert the existing values of the EMP table into 
NEWEMP table when the record is updated in EMP table. 
*/

CREATE OR REPLACE TRIGGER TRG_UPDATE
BEFORE UPDATE ON EMP
FOR EACH ROW

BEGIN

INSERT INTO NEWEMP VALUES(:NEW.EID,:NEW.ENAME,:NEW.DEPTNO,:NEW.DEPTNAME,:NEW.GENDER,:NEW.AGE,:NEW.BASICSAL);


END;
/



/*  UPDATE EMP
SET BASICSAL = 25000
WHERE EID = 101; */
/*Write a PL/SQL block that find  
1 . Area Of Circle  
2 . Area Of Rectangle 
3. Circumference of Circle */ 


SET SERVEROUTPUT ON;
DECLARE
	PI	NUMBER(7,2):=3.14;
	R	NUMBER(5);
	CAREA	NUMBER(5);

	L	NUMBER(5);
	W	NUMBER(5);
	RAREA	NUMBER(5);

	CIR	NUMBER(5);
	


BEGIN
	R:=&R;

	L:=&L;
	W:=&W;

	DBMS_OUTPUT.PUT_LINE('1.AREA OF CIRCLE:');
	CAREA:=R*R*PI;
	DBMS_OUTPUT.PUT_LINE('Area of circle is:'||CAREA);

	DBMS_OUTPUT.PUT_LINE('2.AREA OF RECTANGLE:');
	RAREA:= L*W;
	DBMS_OUTPUT.PUT_LINE('Area of REACTANGLE is:'||RAREA);

	DBMS_OUTPUT.PUT_LINE('2.AREA OF  Circumference :');
	CIR:=2*PI*R;
 	DBMS_OUTPUT.PUT_LINE('Circumference of Circle :'||CIR);



END;

/
SET SERVEROUTPUT OFF;
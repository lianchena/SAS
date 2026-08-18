/* Adapted from W2.txt (lianchena/SAS): a labeled DATALINES dataset of
   patient vitals, summarized with PROC MEANS and listed with PROC PRINT. */
DATA MYDATA;
LABEL ID = 'Identification Number'
	 SBP= 'Systolic Blood Pressure'
	 DBP = 'Diastolic Blood Pressure'
	 AGE = 'Age on Jan 1, 2000'
	 WT = 'Weight'	 ;
INPUT ID $ SBP DBP GENDER $ AGE WT;
DATALINES;
001 120 80 M 15 115
002 130 70 F 25 180
003 140 100 M 89 170
004 120 80 F 30 150
005 125 80 F 20 110
;
PROC MEANS; VAR SBP DBP AGE WT; Title 'model'; RUN;
PROC PRINT; Title 'table'; RUN;

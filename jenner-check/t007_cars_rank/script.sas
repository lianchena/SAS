/* Adapted from tute5.txt (lianchena/SAS): rank SASHELP.CARS within each
   TYPE from most to least expensive, first by hand with a RETAIN counter
   and FIRST.TYPE, then again with PROC RANK -- the two approaches the
   source file compares side by side. */
PROC SORT DATA=SASHELP.CARS OUT=CARS; BY TYPE DESCENDING INVOICE;
DATA CARS1 EXP; SET CARS (KEEP=MAKE MODEL TYPE INVOICE); BY TYPE DESCENDING INVOICE;
IF FIRST.TYPE THEN RANK=0;
RETAIN RANK;
RANK=RANK+1;
IF FIRST.TYPE THEN OUTPUT EXP;
OUTPUT CARS1;
RUN;

PROC PRINT DATA=CARS1(OBS=15); RUN;

* We can use PROC RANK to do the task. Note the default rankings starts at 0 ;
PROC RANK DATA=CARS1 OUT=CARS3 GROUPS=10; BY TYPE;
VAR INVOICE;
RANKS RK1;
RUN;
PROC PRINT DATA=CARS3(OBS=15); RUN;

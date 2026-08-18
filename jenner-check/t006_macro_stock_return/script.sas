/* Adapted from quiz1.txt (lianchena/SAS): the %RET macro computes a stock's
   compounded monthly return for one year from SASHELP.STOCKS, via a
   log-return PROC SQL aggregate. Runs unmodified against SASHELP.STOCKS,
   the same table the source calls it on. */
%MACRO RET(STOCK=, YEAR=);
PROC SORT DATA=SASHELP.STOCKS(KEEP=STOCK DATE ADJCLOSE) OUT=S1;
WHERE STOCK="&STOCK." AND YEAR(DATE)=&YEAR;
BY STOCK DESCENDING DATE;
DATA S2; SET S1;
RET=LAG(ADJCLOSE)/ADJCLOSE-1;
RUN;
PROC SQL;
SELECT DISTINCT STOCK, EXP(SUM(LOG(1+RET)))-1 AS RETURN
FROM S2;
QUIT;
%MEND;
%RET(STOCK=IBM, YEAR=1999); RUN;

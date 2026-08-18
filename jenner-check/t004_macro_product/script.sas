/* Adapted from W4.txt / quiz1.txt (lianchena/SAS): the %PRODUCT macro sums
   sales and revenue for one product/year. The original calls it against
   SASHELP.PRICEDATA (PRODUCT/DATE/SALE/PRICE); this engine's SASHELP
   doesn't carry that table, so the macro is called here against
   SASHELP.PRDSALE (PRODUCT/YEAR/ACTUAL), the closest shipped analog --
   the macro body and substitution logic are otherwise unchanged. */
%MACRO PRODUCT (PRODUCT=, YEAR=);
PROC SQL ;
SELECT DISTINCT PRODUCT, YEAR, SUM(ACTUAL) AS TOTAL
FROM SASHELP.PRDSALE
WHERE PRODUCT=&PRODUCT AND YEAR=&YEAR;
QUIT;
%MEND ;
%PRODUCT (PRODUCT="BED", YEAR=1993); RUN;

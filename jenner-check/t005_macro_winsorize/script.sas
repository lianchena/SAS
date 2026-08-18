/* Adapted from Part2_SASCode.sas / W7.txt (lianchena/SAS): the %WIN macro
   winsorizes one or more continuous variables at the top/bottom 1% within
   each BY group. The original calls it on a firm-year panel read from a
   local LIBNAME (EARNINGS/ROE) that only exists on the author's desktop;
   substituted here with a small inline panel of firm-year profitability
   ratios (GVKEY/FYEAR/ROA/LEV) shaped like the columns %WIN is called on
   in the source file. Macro body is byte-for-byte the source's %WIN. */
DATA PANEL;
INPUT GVKEY FYEAR ROA LEV;
DATALINES;
1001 2015 0.08 1.2
1001 2016 0.11 1.4
1001 2017 -0.35 1.1
1002 2015 0.05 2.1
1002 2016 0.06 2.3
1002 2017 0.09 1.9
1003 2015 0.44 0.8
1003 2016 0.12 0.9
1003 2017 0.10 1.0
1004 2015 0.02 3.5
1004 2016 -0.01 3.9
1004 2017 0.03 4.1
1005 2015 0.15 1.6
1005 2016 0.14 1.7
1005 2017 0.13 1.5
;
RUN;

%MACRO WIN (DATA, SORT, N, VAR);
PROC SORT DATA=&DATA; BY &SORT;
PROC MEANS DATA=&DATA NOPRINT; BY &SORT;
VAR &VAR;
OUTPUT OUT=STAT (DROP=_TYPE_ _FREQ_)
P1=L1-L&N
P99=H1-H&N ;
RUN;
DATA NEW&DATA; MERGE &DATA STAT; BY &SORT;
ARRAY V(*) &VAR;
ARRAY H(*) H1-H&N;
ARRAY L(*) L1-L&N;
DO I=1 TO &N;
IF .<V(I)<L(I) THEN V(I)=L(I);
IF V(I)>H(I) THEN V(I)=H(I);
END;
DROP I H1-H&N L1-L&N;
PROC MEANS DATA=NEW&DATA;
VAR &VAR;
RUN;
%MEND;

%WIN (DATA=PANEL, SORT=FYEAR, N=2, VAR=ROA LEV);
RUN;

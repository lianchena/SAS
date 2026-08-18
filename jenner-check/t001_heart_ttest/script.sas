/* Adapted from W0..txt (lianchena/SAS): descriptive stats and a two-sample
   t-test on cholesterol by weight status, using SASHELP.HEART. */
TITLE "Descriptive statistics on cholesterol based on weight status";
PROC MEANS DATA=SASHELP.HEART N MEAN STDERR CLM;
	CLASS WEIGHT_STATUS;
	VAR CHOLESTEROL;
RUN;

DATA WORK.HEART; SET SASHELP.HEART;
	IF UPCASE(WEIGHT_STATUS) NE "UNDERWEIGHT";
RUN;
TITLE "PROC TTEST - Cholesterol vs weight status";
PROC TTEST DATA=WORK.HEART;
	CLASS WEIGHT_STATUS;
	VAR CHOLESTEROL;
RUN;

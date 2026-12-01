options obs=100; /* cap input rows for the captured run */

/* small mock diagnosis table in the shape the macro expects: one row per claim, proc_dx1-proc_dx10 */
data GI_endo_cohort_SASD_fl2014_2;
  length id 8 proc_dx1-proc_dx10 $6;
  
  input id proc_dx1-proc_dx4;
  datalines;
1 4280 25000 . .
2 40291 5859 2724 .
3 V4501 4019 . .
4 1510 1970 2780 311
5 7850 3051 29630 .
6 5718 2859 . .
7 4019 . . .
8 042 7994 . .
;
run;

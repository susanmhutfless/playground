options obs=100; /* cap input rows for the captured run */

/* small mock hospital table in the shape the macro expects: one row per stay, diag01-diag25 */
data hosp_0405;
  length id 8 diag01-diag25 $6;
  input id diag01-diag05;
  datalines;
1 I500 E119 . . .
2 I110 N189 E785 . .
3 I48 I10 . . .
4 C189 C787 E669 F329 .
5 R000 F101 J449 . .
6 K7469 D509 . . .
7 B20 R634 . . .
8 I10 . . . .
;
run;

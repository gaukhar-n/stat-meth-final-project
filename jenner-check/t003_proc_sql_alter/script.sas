/* Adapted from code.sas (gaukhar-n/stat-meth-final-project).
 * Same inline-sample substitution as the other bundles here, but this
 * one drops the pre-computed 'time' column and rebuilds it with the
 * author's own PROC SQL ALTER TABLE + UPDATE step (their technique for
 * deriving time = year - 2011), unmodified. */

data gnb_final;
  length country $10 code $3;
  input country $ year cft elc gdp num_deaths_ap code $;
  datalines;
Albania 2012 69.96 99.90 4247.63 1514 ALB
Albania 2013 71.78 100.00 4413.06 1544 ALB
Albania 2014 73.98 100.00 4578.63 1570 ALB
Albania 2015 75.37 100.00 3952.80 1611 ALB
Albania 2016 77.42 100.00 4124.06 1611 ALB
Estonia 2012 91.18 100.00 17534.42 537 EST
Estonia 2013 91.65 100.00 19174.10 505 EST
Estonia 2014 92.14 100.00 20367.10 508 EST
Estonia 2015 92.61 100.00 17522.23 456 EST
Estonia 2016 92.89 100.00 18237.30 451 EST
;
run;

/* original: PROC SQL; ALTER TABLE GNB.final ADD time NUM (8); QUIT; */
PROC SQL;
ALTER TABLE gnb_final ADD time NUM (8);
QUIT;

/* original: PROC SQL; UPDATE GNB.final SET time=year-2011; QUIT; */
PROC SQL;
UPDATE gnb_final SET time=year-2011;
QUIT;

proc print data=gnb_final;
run;

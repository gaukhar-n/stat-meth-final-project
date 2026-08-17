/* Adapted from code.sas (gaukhar-n/stat-meth-final-project).
 * Same inline-sample substitution as the other bundles here. This is
 * the author's interaction-effect test from their "Test for interaction
 * effect" section (CFT*ELC cross term in a negative-binomial GEE model),
 * run unmodified (TYPE=exch working correlation, one of their working
 * correlation choices, to keep the GEE fit well-conditioned on this
 * small sample). */

data gnb_final;
  length country $10 code $3;
  input country $ year cft elc gdp num_deaths_ap code $ time;
  datalines;
Albania 2012 69.96 99.90 4247.63 1514 ALB 1
Albania 2013 71.78 100.00 4413.06 1544 ALB 2
Albania 2014 73.98 100.00 4578.63 1570 ALB 3
Albania 2015 75.37 100.00 3952.80 1611 ALB 4
Albania 2016 77.42 100.00 4124.06 1611 ALB 5
Estonia 2012 91.18 100.00 17534.42 537 EST 1
Estonia 2013 91.65 100.00 19174.10 505 EST 2
Estonia 2014 92.14 100.00 20367.10 508 EST 3
Estonia 2015 92.61 100.00 17522.23 456 EST 4
Estonia 2016 92.89 100.00 18237.30 451 EST 5
Fiji 2012 37.93 91.13 4591.56 692 FJI 1
Fiji 2013 38.32 91.75 4840.69 688 FJI 2
Fiji 2014 38.83 93.69 5605.57 685 FJI 3
Fiji 2015 39.16 95.15 5390.75 691 FJI 4
Fiji 2016 39.56 96.62 5651.32 675 FJI 5
Iceland 2012 100.00 100.00 45910.02 61 ISL 1
Iceland 2013 100.00 100.00 49522.24 61 ISL 2
Iceland 2014 100.00 100.00 54241.93 59 ISL 3
Iceland 2015 100.00 100.00 52564.43 60 ISL 4
Iceland 2016 100.00 100.00 61466.80 57 ISL 5
Norway 2012 100.00 100.00 101524.14 1340 NOR 1
Norway 2013 100.00 100.00 102913.45 1306 NOR 2
Norway 2014 100.00 100.00 97019.18 1264 NOR 3
Norway 2015 100.00 100.00 74355.52 1169 NOR 4
Norway 2016 100.00 100.00 70459.18 1128 NOR 5
;
run;

/* original ("Test for interaction effect" section):
   proc genmod data = gnb.final(where=(num_deaths_ap<1000000));
   class country;
   model Num_deaths_AP = CFT ELC time CFT*ELC/dist=nb link=log;
   REPEATED SUBJECT=country / TYPE=ar CORRW;
   run; quit;*p -0.00000; */
proc genmod data = gnb_final(where=(num_deaths_ap<1000000));
class country;
model num_deaths_ap = cft elc time cft*elc/dist=nb link=log;
REPEATED SUBJECT=country / TYPE=exch CORRW;
run; quit;

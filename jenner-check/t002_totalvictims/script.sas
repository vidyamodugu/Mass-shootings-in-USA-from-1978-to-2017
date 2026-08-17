/* Adapted from "project MAcros.sas" (repo: vidyamodugu/Mass-shootings-in-USA-from-1978-to-2017) */
/* Mock sample of the gunviolence_mass dataset the original script reads via
   libname p "/folders/myfolders/Data sets"; the LIBNAME/FILENAME assignment
   is replaced here with an inline DATA step carrying the same columns. */
data p.gunviolence_mass;
   length location $30 gender $1;
   input year total_victims gender $ location $30.;
   datalines;
1982 6 M Miami,FL
1984 8 M Anniston,AL
1986 4 F Palm_Bay,FL
1989 6 M Stockton,CA
1991 5 M Iowa_City,IA
1993 8 M Fayetteville,NC
1995 5 M Corona,CA
1998 5 M Edinboro,PA
1999 15 M Littleton,CO
2003 7 M Lockport,NY
2005 6 M Trolley_Square,UT
2007 33 M Blacksburg,VA
2009 13 M Binghamton,NY
2012 27 M Newtown,CT
2015 14 M SanBernardino,CA
2017 61 M LasVegas,NV
;
run;

/*using user defined macro variables*/
%let year=1982;
/*using options and SUM function*/
PROC SQL number;
CREATE table p.Totalvictims as
select &year as year 'Year' format=4.,sum(total_victims)as Totalvictims
from p.GUNVIOLENCE_MASS
WHERE YEAR=&year ;
quit;

proc print data=p.Totalvictims;
run;

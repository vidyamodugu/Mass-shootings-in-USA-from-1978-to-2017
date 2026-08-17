/* Adapted from "project MAcros.sas" (repo: vidyamodugu/Mass-shootings-in-USA-from-1978-to-2017) */
/* Mock sample of the gunviolence_mass dataset, same shape as the original
   two-level p.gunviolence_mass table (see t002 for the fuller sample). */
data p.gunviolence_mass;
   length location $30 gender $1;
   input year total_victims gender $ location $30.;
   datalines;
1982 6 M Miami,FL
1982 4 M Anniston,AL
1982 5 F PalmBay,FL
1984 8 M Stockton,CA
1986 4 M IowaCity,IA
;
run;

/*data lookup table*/
/*using NOEXEC options and SUM function*/
%let year= 1982;
options MPRINT;
PROC SQL ;

select sum(total_victims)
      into :total
from p.GUNVIOLENCE_MASS
WHERE YEAR= &year ;
quit;

title "Total victims for the &year";
footnote "Total Victims: &total";

proc print data=p.gunviolence_mass;
where year=&year;
run;

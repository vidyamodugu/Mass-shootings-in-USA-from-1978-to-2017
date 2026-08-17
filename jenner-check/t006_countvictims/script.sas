/* Adapted from "project MAcros.sas" (repo: vidyamodugu/Mass-shootings-in-USA-from-1978-to-2017) */
/* Mock sample of the gunviolence_mass dataset, same shape as the original
   two-level p.gunviolence_mass table (see t002 for the fuller sample). */
data p.gunviolence_mass;
   length location $30 gender $1;
   input year total_victims gender $ location $30.;
   datalines;
2007 33 M Blacksburg,VA
2017 61 M LasVegas,NV
2017 4 M SutherlandSprings,TX
;
run;

/* using positional parameters */
%macro countvictims(yr);
options MPRINT;
proc sql;
select year, total_victims, count(total_victims) as totalvictims
from p.gunviolence_mass
where year=&yr
group by year;
title "incidents in &yr";
quit;
%mend countvictims;

options mprint;
%countvictims(2017)

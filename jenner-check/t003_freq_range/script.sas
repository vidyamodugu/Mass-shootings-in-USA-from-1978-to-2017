/* Adapted from "project MAcros.sas" (repo: vidyamodugu/Mass-shootings-in-USA-from-1978-to-2017) */
/* Mock sample of the gunviolence_mass dataset, same shape as the original
   two-level p.gunviolence_mass table (see t002 for the fuller sample). */
data p.gunviolence_mass;
   length location $30 gender $1;
   input year total_victims gender $ location $30.;
   datalines;
2007 33 M Blacksburg,VA
2009 13 M Binghamton,NY
2011 6 M Tucson,AZ
2012 27 M Newtown,CT
2013 12 M WashingtonDC,DC
2014 6 M IsleVista,CA
2015 14 M SanBernardino,CA
2016 49 M Orlando,FL
2017 61 M LasVegas,NV
;
run;

/* using macro evaluation functions */
%let thisyear = 2017;
%let lastyear = %eval(&thisyear - 10);
%put &=thisyear &=lastyear;
options MPRINT;
proc freq data=p.gunviolence_mass;
where year between &lastyear and &thisyear;
table Total_Victims;
title "incidents from &lastyear to &thisyear";
run;

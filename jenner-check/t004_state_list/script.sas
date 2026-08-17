/* Adapted from "project MAcros.sas" (repo: vidyamodugu/Mass-shootings-in-USA-from-1978-to-2017) */
/* Mock sample of the mg_state dataset the original script reads via
   libname p "/folders/myfolders/Data sets"; the LIBNAME/FILENAME assignment
   is replaced here with an inline DATA step carrying the same column. */
data p.mg_state;
   length state $2;
   input state $;
   datalines;
FL
CA
NV
CT
TX
;
run;

/* storing list of values in a macro variable */
proc sql noprint;
select distinct state
into :ST
separated by ','
from p.mg_state;
quit;

%put &st;

data _null_;
put "states in scope: &st";
run;

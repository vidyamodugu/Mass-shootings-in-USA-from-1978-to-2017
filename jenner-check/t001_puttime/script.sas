/* Adapted from "project MAcros.sas" (repo: vidyamodugu/Mass-shootings-in-USA-from-1978-to-2017) */
/* using macro definition */
options mcompilenote = all;
%macro puttime;
%put the current time is %sysfunc(time(), timeampm.).;
%mend puttime;

/* calling macros */
options MPRINT;
%puttime

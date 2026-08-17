/* cap input rows for the captured run */
options obs=100;
/* the original script assigns libname p to a local folder path
   (/folders/myfolders/Data sets); here p is aliased to WORK so the
   two-level names in the script resolve without any external path */
libname p (work);

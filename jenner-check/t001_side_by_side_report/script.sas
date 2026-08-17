/* create space dataset */
data space;

  label
    sp1=""
    sp2="";

    sp1="";
    sp2="";

run;quit;

data have;          /* spacer */
  merge sashelp.class space sashelp.cars(obs=19 keep=make model type mpg_city);
run;quit;

/*
   Jenner's sashelp library does not ship sashelp.cntainer (the second table
   used in the upstream script), so this bundle substitutes sashelp.cars,
   trimmed to the same row count, as the second side-by-side table. The
   %utlfkil() file-delete-if-exists call from the original is also dropped
   (ODS EXCEL overwrites the target file on its own; %utlfkil is an external
   macro from the author's personal library and isn't defined in this repo),
   and the hardcoded d:/xls/... path becomes a relative ./output/ path.
   Everything else -- the spacer dataset, the positional MERGE, the PROC
   REPORT + label '00'x trick, and the ODS EXCEL wrapper -- is unchanged.
*/

ods listing;
ods excel
     file='./output/sideBySide.xlsx'
     style=minimal
     options(sheet_name="side2side");

proc report data=have;
    label sp1='00'x sp2='00'x;
run;quit;
ods excel close;

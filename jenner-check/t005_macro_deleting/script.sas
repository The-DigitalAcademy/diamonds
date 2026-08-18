/* Adapted from all_functions.sas (The-DigitalAcademy/diamonds) — the
   %deleting macro, called exactly as the author calls it in the repo
   (%deleting(2)). Seeds a small "diamonds" dataset inline (same
   11-column schema the original loaded from a hardcoded SAS Studio path)
   with an index=2 row so the delete has a real record to remove. The
   %deleting definition and call are unmodified from the source file. */

data diamonds;
  infile datalines truncover;
  input index carat cut $ color $ clarity $ depth table price x y z;
  datalines;
1 0.23 Ideal E SI2 61.5 55 326 3.95 3.98 2.43
2 0.21 Premium E SI1 59.8 61 326 3.89 3.84 2.31
3 0.23 Good E VS1 56.9 65 327 4.05 4.07 2.31
;
run;

/*delete function*/

%macro deleting(user);
%put user=&user;
data diamonds;
    set diamonds;
    if index = &user then delete;
run;
%mend deleting;

%deleting(2);

proc print data=diamonds;
run;

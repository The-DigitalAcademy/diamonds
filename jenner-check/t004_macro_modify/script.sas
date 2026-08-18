/* Adapted from all_functions.sas (The-DigitalAcademy/diamonds) — the
   %modify macro, called exactly as the author calls it in the repo
   (%modify(1, 0.3, "premium", "N", "X3", 12.3, 43, 294, 1.23, 5.21, 34.1)).
   Seeds a small "diamonds" dataset inline (same 11-column schema the
   original loaded from a hardcoded SAS Studio path) with an index=1 row
   so MODIFY ... WHERE index=1 has a real record to update. The %modify
   definition and call are unmodified from the source file. */

data work.diamonds;
  infile datalines truncover;
  input index carat cut $ color $ clarity $ depth table price x y z;
  datalines;
1 0.23 Ideal E SI2 61.5 55 326 3.95 3.98 2.43
2 0.21 Premium E SI1 59.8 61 326 3.89 3.84 2.31
;
run;

/*modify function*/

%macro modify(index, carat, cut, color, clarity, depth, table, x, y, z, price);
	 %do;
	 		data diamonds;
	 			modify work.diamonds;
	 			color =  &color;
	 			carat = &carat;
	 			cut = &cut;
	 			clarity = &clarity;
	 			depth= &depth;
	 			table=&table;
	 			price=&price;
	 			x= &x;
                y = &y;
                z= &z;
	 			
	 			where index = &index;
	 		run;
	 %end;
	 
	 proc print data = diamonds;
	 run;
	    			

%mend modify;

%modify(1, 0.3, "premium", "N", "X3", 12.3, 43,294,1.23,5.21,34.1);

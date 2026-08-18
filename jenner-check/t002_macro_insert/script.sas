/* Adapted from all_functions.sas (The-DigitalAcademy/diamonds) — the
   %insert macro, called exactly as the author calls it in the repo.
   Original loaded a working "diamonds" dataset from a hardcoded SAS Studio
   path before appending the new row; here the same 11-column schema is
   seeded inline so the macro caller is self-contained. The %insert
   definition and call below are unmodified from the source file. */

data diamonds;
  infile datalines truncover;
  input index carat cut $ color $ clarity $ depth table price x y z;
  datalines;
1 0.23 Ideal E SI2 61.5 55 326 3.95 3.98 2.43
2 0.21 Premium E SI1 59.8 61 326 3.89 3.84 2.31
3 0.23 Good E VS1 56.9 65 327 4.05 4.07 2.31
;
run;

/*insert function*/

%macro insert(index=, carat=, cut=, color=, clarity=, depth=, table=, x=, y=, z=, price=);
	 			
	 		data new_diamond;
	 			index = &index;
	        carat = &carat;
	 			cut = &cut;
	 			color =  &color;
	 			clarity = &clarity;
	 			depth= &depth;
	 			table=&table;
	 			price=&price;
	 			x= &x;
                y = &y;
                z= &z;
	 
	 		run;
	 			

%MEND insert;


%insert(index=53941 ,carat=0.3, cut="premium", color="N",clarity='X3',depth= 12.3,table= 43,price=294,x=1.23,y=5.21,z=34.1);
	 			
	 
DATA diamonds; 
   SET diamonds new_diamond;
run;
PROC PRINT DATA = diamonds; 
RUN;  
quit;

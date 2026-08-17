/* Adapted from assignments.sas (GilHenriques/ClinicalTrialsAnalysisInSAS).
   Original imported Patients.xlsx from a hardcoded SAS Studio path via
   `filename patfile '/home/u59181127/sasuser.v94/.../Patients.xlsx'; proc import ...`.
   Here that PROC IMPORT is replaced with an equivalent inline DATA step carrying
   a sample of the same rows/columns (Name, Sex, Height, Weight, Day, Month, Year)
   straight from the repo's own Patients.xlsx. Everything from "Calculate patients'
   age" onward is unmodified from the original script. */

data patients;
	length Name $10 Sex $1;
	input Name $ Sex $ Height Weight Day Month Year;
	datalines;
Joe M 67 120 23 2 1997
John M 56.6 90 15 11 2002
Pat F 53.5 67 25 10 1996
Rick M 70.1 80 1 7 1986
Henry M 63.5 78 25 7 1980
James M 45.3 83 7 3 1971
Mary F 65 67.5 13 5 1971
Janet F 45.6 112.5 30 10 1971
Bill M 57.4 84 6 3 2001
Bob M 34.6 99.5 30 8 1995
Tom M 51.3 50.5 22 3 1955
Jody F 64.3 90 11 7 1994
Ash F 56.3 77 23 9 1945
Tony M 66.5 112 3 9 1959
Philip M 72 150 9 3 2003
Lilly F 64.8 128 18 6 1971
Ronald M 67 133 31 3 1984
Thomas M 57.5 85 28 6 1991
Jeffrey M 66.5 112 1 8 2003
Jose M 67 150 30 1 1995
;
run;

/* Calculate patients' age - Assignment 2 */
data patients;
	set patients;
	format dob1 date9.;

	dob = compress(cat(Month, '/', Day, '/', Year));
	dob1 = input(dob, mmddyy10.);

	Age = (today() - dob1) /365;
run;

/* Create summary stats - Assignment 3 */
proc sort data = patients;
	by sex;
run;

proc means data = patients;
	var age;
	output out = pat_age;
run;

proc means data = patients;
	var age;
	by sex;
	output out = pat_sex;
run;

proc print data = pat_age noobs;
run;

proc print data = pat_sex noobs;
run;

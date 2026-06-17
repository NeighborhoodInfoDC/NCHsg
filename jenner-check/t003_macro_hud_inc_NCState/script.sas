/**************************************************************************
 Program:  Hud_inc_NCState.sas
 Library:  NCHsg
 Project:  NeighborhoodInfo DC
 Author:   Yipeng Su
 Created:  12/12/2019
 Version:  SAS 9.2
 Environment:  Windows
 
 Description:  Autocall macro to calculate HUD income categories for
 IPUMS data, variable HUD_INC.
 
 Values:
 1  =  <=30% AMI (extremely low)
 2  =  31-50% AMI (very low)
 3  =  51-80% AMI (low)
 4  =  81-120% AMI (middle)
 5  =  120-200% AMI (high)
 6  =  >=200% (extremely high)
 -99  =  N/A (income not reported)

 Modifications: Yipeng Su from Hud_inc_RegHSG for NCHsg project.
**************************************************************************/

/** Macro Hud_inc_RegHsg - Start Definition **/

%macro Hud_inc_NCState(hhinc=, hhsize=  );

  ** HUD income categories (<year>) **;

  if &hhinc. in ( 9999999, .n ) then hud_inc = .n;
  else do;

        select ( numprec );
      when ( 1 )
        do;
          if hhincome <= ELI_1 then hud_inc = 1;
          else if ELI_1 < hhincome <= l50_1 then hud_inc = 2;
          else if l50_1 < hhincome <= l80_1 then hud_inc = 3;
          else if l80_1 < hhincome <= l50_1*2.4 then hud_inc = 4;
          else if l50_1*2.4 < hhincome <= l50_1*4 then hud_inc = 5;
		  else if l50_1*4 < hhincome then hud_inc = 6;
        end;
      when ( 2 )
        do;
          if hhincome <= ELI_2 then hud_inc = 1;
          else if ELI_2 < hhincome <= l50_2 then hud_inc = 2;
          else if l50_2 < hhincome <= l80_2 then hud_inc = 3;
          else if l80_2 < hhincome <= l50_2*2.4 then hud_inc = 4;
          else if l50_2*2.4 < hhincome<= l50_2*4 then hud_inc = 5;
		  else if l50_2*4 < hhincome then hud_inc = 6;
        end;
      when ( 3 )
        do;
          if hhincome <= ELI_3 then hud_inc = 1;
          else if ELI_3 < hhincome <= l50_3 then hud_inc = 2;
          else if l50_3 < hhincome <= l80_3 then hud_inc = 3;
          else if l80_3 < hhincome <= l50_3*2.4 then hud_inc = 4;
          else if l50_3*2.4 < hhincome<= l50_3*4 then hud_inc = 5;
		  else if l50_3*4 < hhincome then hud_inc = 6;
        end;
      when ( 4 )
        do;
          if hhincome <= ELI_4 then hud_inc = 1;
          else if ELI_4 < hhincome <= l50_4 then hud_inc = 2;
          else if l50_4 < hhincome <= l80_4 then hud_inc = 3;
          else if l80_4 < hhincome <= l50_4*2.4 then hud_inc = 4;
          else if l50_4*2.4 < hhincome<= l50_4*4 then hud_inc = 5;
		  else if l50_4*4 < hhincome then hud_inc = 6;
        end;
      when ( 5 )
        do;
          if hhincome <= ELI_5 then hud_inc = 1;
          else if ELI_5 < hhincome <= l50_5 then hud_inc = 2;
          else if l50_5 < hhincome <= l80_5 then hud_inc = 3;
          else if l80_5 < hhincome <= l50_5*2.4 then hud_inc = 4;
          else if l50_5*2.4 < hhincome<= l50_5*4 then hud_inc = 5;
		  else if l50_5*4 < hhincome then hud_inc = 6;
        end;
      when ( 6 )
        do;
          if hhincome <= ELI_6 then hud_inc = 1;
          else if ELI_6 < hhincome <= l50_6 then hud_inc = 2;
          else if l50_6 < hhincome <= l80_6 then hud_inc = 3;
          else if l80_6 < hhincome <= l50_6*2.4 then hud_inc = 4;
          else if l50_6*2.4 < hhincome<= l50_6*4 then hud_inc = 5;
		  else if l50_6*4 < hhincome then hud_inc = 6;
        end;
      when ( 7 )
        do;
          if hhincome <= ELI_7 then hud_inc = 1;
          else if ELI_7 < hhincome <= l50_7 then hud_inc = 2;
          else if l50_7 < hhincome <= l80_7 then hud_inc = 3;
          else if l80_7 < hhincome <= l50_7*2.4 then hud_inc = 4;
          else if l50_7*2.4 < hhincome<= l50_7*4 then hud_inc = 5;
		  else if l50_7*4 < hhincome then hud_inc = 6;
        end;
      otherwise
        do;
          if hhincome <= ELI_8 then hud_inc = 1;
          else if ELI_8 < hhincome <= l50_8 then hud_inc = 2;
          else if l50_8 < hhincome <= l80_8 then hud_inc = 3;
          else if l80_8 < hhincome <= l50_8*2.4 then hud_inc = 4;
          else if l50_8*2.4 < hhincome<= l50_8*4 then hud_inc = 5;
		  else if l50_8*4 < hhincome then hud_inc = 6;
        end;
    end;

  end;

  label hud_inc = "HUD income categories";
  
%mend Hud_inc_NCState;

/** End Macro Definition **/



/* Caller exercising the Hud_inc_NCState macro from this repo. The macro
   classifies a household into one of six HUD income categories (1 = <=30% AMI
   extremely low ... 6 = >=200% AMI) from household income (hhincome), household
   size (numprec), and the HUD income-limit thresholds by family size
   (ELI_n / l50_n / l80_n). Mock frame supplies an AMI ladder and a spread of
   incomes so the category branches and the income-not-reported (.N) path are
   exercised. */
data nc_households;
  length serial 8;
  input serial numprec hhincome hhinc
        ELI_1 l50_1 l80_1 ELI_2 l50_2 l80_2 ELI_3 l50_3 l80_3 ELI_4 l50_4 l80_4;
  datalines;
1 1  12000  12000  19250 32100 51350 22000 36700 58700 24750 41250 66050 27500 45850 73400
2 2  35000  35000  19250 32100 51350 22000 36700 58700 24750 41250 66050 27500 45850 73400
3 3  60000  60000  19250 32100 51350 22000 36700 58700 24750 41250 66050 27500 45850 73400
4 4  90000  90000  19250 32100 51350 22000 36700 58700 24750 41250 66050 27500 45850 73400
5 1 130000 130000  19250 32100 51350 22000 36700 58700 24750 41250 66050 27500 45850 73400
6 2 300000 300000  19250 32100 51350 22000 36700 58700 24750 41250 66050 27500 45850 73400
7 3  50000 9999999 19250 32100 51350 22000 36700 58700 24750 41250 66050 27500 45850 73400
;
run;

data nc_hud_inc;
  set nc_households;
  %Hud_inc_NCState( hhinc=hhinc, hhsize=numprec )
run;

proc freq data=nc_hud_inc;
  tables hud_inc / missing;
run;

proc print data=nc_hud_inc noobs;
  var serial numprec hhincome hud_inc;
run;

/* ---- mock inline data replacing the repo's proc http / proc import fetch ---- */
/* Synthetic rows (10 countries, one per WHO/UN region bucket used by the repo's
   region_group format) shaped like data/2015.csv, data/2016.csv,
   data/whs2016_AnnexB-edit.csv and data/MH_12-edit.xls. Values are fabricated,
   not copied from the real World Happiness Report / WHO tables. */

data Happiness2015_raw;
    infile datalines dsd dlm=',' missover;
    length Country $30 Region $30;
    input Country $ Region $ Happiness_Rank Happiness_Score Standard_Error
          Economy__GDP_per_Capita_ Family Health__Life_Expectancy_ Freedom
          Trust__Government_Corruption_ Generosity Dystopia_Residual;
    datalines;
Solvania,Western Europe,1,7.40,0.030,1.35,1.30,0.90,0.62,0.38,0.28,2.45
Nortasia,Australia and New Zealand,2,7.30,0.032,1.28,1.25,0.92,0.60,0.30,0.30,2.55
Kelmoria,Eastern Asia,3,6.90,0.028,1.10,1.05,0.85,0.55,0.20,0.22,2.60
Duvantia,Central and Eastern Europe,4,6.50,0.031,0.95,1.00,0.80,0.50,0.18,0.20,2.50
Farhaven,Middle East and Northern Africa,5,6.10,0.035,0.90,0.85,0.70,0.35,0.15,0.18,2.80
Rensberg,North America,6,7.10,0.029,1.30,1.10,0.88,0.58,0.28,0.26,2.30
Talmira,Southeastern Asia,7,5.90,0.033,0.75,0.80,0.65,0.45,0.12,0.16,2.70
Ostrelia,Southern Asia,8,5.20,0.036,0.55,0.60,0.55,0.30,0.10,0.12,2.90
Cavendia,Latin America and Caribbean,9,6.60,0.030,0.85,1.05,0.78,0.52,0.14,0.24,2.65
Zumbara,Sub-Saharan Africa,10,4.30,0.040,0.20,0.45,0.35,0.28,0.08,0.10,2.95
;
run;

data Happiness2016_raw;
    infile datalines dsd dlm=',' missover;
    length Country $30 Region $30;
    input Country $ Region $ Happiness_Rank Happiness_Score
          Lower_Confidence_Interval Upper_Confidence_Interval
          Economy__GDP_per_Capita_ Family Health__Life_Expectancy_ Freedom
          Trust__Government_Corruption_ Generosity Dystopia_Residual;
    datalines;
Solvania,Western Europe,1,7.55,7.45,7.65,1.42,1.33,0.93,0.65,0.40,0.30,2.50
Nortasia,Australia and New Zealand,2,7.42,7.30,7.54,1.34,1.28,0.94,0.63,0.32,0.31,2.58
Kelmoria,Eastern Asia,3,7.05,6.90,7.20,1.18,1.10,0.87,0.57,0.22,0.23,2.65
Duvantia,Central and Eastern Europe,4,6.62,6.48,6.76,1.02,1.04,0.82,0.52,0.19,0.21,2.55
Farhaven,Middle East and Northern Africa,5,6.00,5.80,6.20,0.86,0.83,0.68,0.33,0.14,0.17,2.85
Rensberg,North America,6,7.22,7.08,7.36,1.36,1.14,0.90,0.60,0.30,0.27,2.35
Talmira,Southeastern Asia,7,6.02,5.85,6.19,0.80,0.83,0.67,0.47,0.13,0.17,2.72
Ostrelia,Southern Asia,8,5.30,5.10,5.50,0.60,0.63,0.57,0.31,0.11,0.13,2.92
Cavendia,Latin America and Caribbean,9,6.75,6.58,6.92,0.90,1.08,0.80,0.54,0.15,0.25,2.68
Zumbara,Sub-Saharan Africa,10,4.10,3.90,4.30,0.00,0.42,0.33,0.26,0.07,0.09,2.98
;
run;

data HealthStats_raw;
    infile datalines dsd dlm=',' missover;
    length Country $30;
    input Country $ Population $ Life_Exp_M Life_Exp_F Life_Exp Healthy_Life_Exp
          Maternal_mortality Under_5_Mortality Neonatal_mortality
          Alcohol_Consumption Family_Planning Teen_birthrate Tobacco_M Tobacco_F
          Health Stunting Wasting Overweight Drinking_Water Sanitation Death_ND
          Death_Conflicts;
    datalines;
Solvania,8 300,79.0,84.0,81.5,71.0,6,3.8,1.9,10.5,80.0,8.0,20.0,15.0,60,2.0,1.0,20.0,99,98,0.0,0.0
Nortasia,24 100,81.0,85.0,83.0,73.0,5,3.5,1.7,9.8,82.0,7.0,18.0,13.0,58,1.8,0.9,22.0,100,99,0.0,0.0
Kelmoria,42 500,76.0,82.0,79.0,69.0,12,7.0,3.2,7.2,74.0,10.0,30.0,4.0,62,3.5,2.0,10.0,96,90,0.1,0.0
Duvantia,9 700,72.0,80.0,76.0,66.0,18,8.5,4.0,11.4,70.0,15.0,35.0,22.0,64,4.0,2.5,18.0,97,92,0.2,0.0
Farhaven,31 200,70.0,74.0,72.0,63.0,60,22.0,12.0,1.2,60.0,25.0,45.0,5.0,68,9.0,5.0,9.0,88,80,0.5,3.0
Rensberg,36 000,78.0,83.0,80.5,70.0,8,4.5,2.1,8.9,85.0,9.0,22.0,16.0,66,2.2,1.2,24.0,100,99,0.1,0.0
Talmira,90 000,71.0,76.0,73.5,64.0,45,18.0,9.5,3.5,66.0,30.0,40.0,3.0,55,15.0,6.5,7.0,90,78,0.3,0.1
Ostrelia,1 300 000,66.0,68.0,67.0,58.0,140,45.0,25.0,0.8,55.0,50.0,,,50,35.0,15.0,4.0,85,45,0.6,0.2
Cavendia,52 000,73.0,79.0,76.0,66.0,55,17.0,8.0,6.0,72.0,28.0,30.0,10.0,63,7.0,3.5,15.0,94,88,0.3,0.0
Zumbara,18 500,55.0,58.0,56.5,49.0,420,95.0,38.0,1.0,40.0,55.0,,,40,42.0,10.0,6.0,54,30,0.9,42.0
;
run;

data SuicideRates_raw;
    infile datalines dsd dlm=',' missover;
    length Country $30;
    input Country $ Y2015 Y2010 Y2005 Y2000;
    datalines;
Solvania,7.5,7.8,8.2,8.5
Nortasia,6.1,6.4,6.8,7.0
Kelmoria,9.4,9.8,10.1,10.5
Duvantia,12.2,12.8,13.5,14.0
Farhaven,3.5,3.8,4.0,4.2
Rensberg,8.8,9.0,9.3,9.5
Talmira,5.0,5.3,5.7,6.0
Ostrelia,4.2,4.5,4.8,5.0
Cavendia,7.0,7.3,7.6,7.9
Zumbara,10.8,11.2,11.6,12.0
;
run;

/* ---- from here down: repo's own data-preparation logic, byte-for-byte from
   STAT6250-02_s17-team-4_project2_data_preparation.sas (proc format + the
   sort/merge/sql steps), with the proc-http loader macro removed since the
   mock data above already stands in for it ---- */

proc format;
	value $region_group
	"Central and Eastern Europe"="Europe"
	"Western Europe"="Europe"
	"Australia and New Zealand"="Asia and Pacific"
	"Eastern Asia"="Asia and Pacific"
	"Southeastern Asia"="Asia and Pacific"
	"Southern Asia"="Asia and Pacific"
	"Latin America and Caribbean"="America"
	"North America"="America"
	"Middle East and Northern Africa"="Africa"
	"Sub-Saharan Africa"="Africa"
	;
run;

proc sort
        nodupkey
        data=Happiness2015_raw
        dupout=Happiness2015_raw_dups
        out=Happiness2015_raw_sorted(rename=(Economy__GDP_per_Capita_=GDP
				Health__Life_Expectancy_=Life_Exp_Index
				Trust__Government_Corruption_=Trust))
    ;
    by
        Country
    ;
run;
proc sort
        nodupkey
        data=Happiness2016_raw
        dupout=Happiness2016_raw_dups
        out=Happiness2016_raw_sorted(rename=(Economy__GDP_per_Capita_=GDP
				Health__Life_Expectancy_=Life_Exp_Index
				Trust__Government_Corruption_=Trust))
    ;
    by
        Country
    ;
run;
proc sort
        nodupkey
        data=HealthStats_raw
        dupout=HealthStats_raw_dups
        out=HealthStats_raw_sorted(rename=(Life_Exp=Life_Expectancy))
    ;
    by
        Country
    ;
run;
proc sort
        nodupkey
        data=SuicideRates_raw
        dupout=SuicideRates_raw_dups
        out=SuicideRates_raw_sorted
    ;
    by
        Country
    ;
run;

proc sql;
    create table H2015_Health_Suicide as
        select
			A.*,
			B.Life_Expectancy, B.alcohol_consumption, B.health, B.sanitation,
			C.Y2015 as Suicide_Rate label "Suicide_Rate"
        from
            Happiness2015_raw_sorted as A
            left join
            HealthStats_raw_sorted as B
            on A.Country = B.Country
			left join
			SuicideRates_raw_sorted as C
			on A.Country = C.Country
    ;
quit;

data Happiness_yoy_GDP(keep=Country Region GDP_2015 GDP_2016 GDP_increase);
	merge Happiness2015_raw_sorted(rename=(GDP=GDP_2015))
		  Happiness2016_raw_sorted(rename=(GDP=GDP_2016))
	;
	by country;
	if GDP_2015 = 0 then
	    GDP_increase = .;
	else
        GDP_increase=(GDP_2016-GDP_2015)/GDP_2015;
run;

data happiness_yoy(drop=lower_confidence_interval
						upper_confidence_interval);
	retain
		year;
	set
		Happiness2015_raw_sorted(
			in=happiness2015_data_row
		)
		Happiness2016_raw_sorted(
			in=happiness2016_data_row
		)
	;
	by
		Country
	;
	if
		happiness2015_data_row=1
	then
		do;
			year=2015;
		end;
	else if
		happiness2016_data_row=1
	then
		do;
			year=2016;
		end;
	output;
run;

proc sort
    data=Happiness2016_raw_sorted
    out=H2016_sorted_by_hscore;
    by descending happiness_score;
run;

proc sort data=Happiness_yoy_GDP out=GDP_sorted;
	by descending GDP_increase;
run;

data top20_GDP_increase;
	set GDP_sorted (firstobs=1 obs=20);
run;

data happiness_yoy_continents;
	set happiness_yoy;
	format region region_group.;
run;

proc print data=happiness_yoy_continents label;
	var country region happiness_score GDP;
	label region="Continent Group";
run;

proc means data=H2015_Health_Suicide n mean min max;
	var happiness_score life_expectancy suicide_rate;
run;

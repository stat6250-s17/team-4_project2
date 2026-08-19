proc reg data=H2015_health_suicide;
	model
		Life_Expectancy=GDP Alcohol_Consumption Health
	Sanitation Suicide_Rate
	;
run;

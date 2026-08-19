proc glm data=happiness_yoy_continents;
	class region;
	model happiness_score=region;
	means region/lsd;
	means region/hovtest=levene;
	output out=resids r=res;
run;

proc univariate normal plot;
	var res;
run;

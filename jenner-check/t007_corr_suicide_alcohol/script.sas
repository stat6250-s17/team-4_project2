proc corr data=H2015_health_suicide plots=matrix(histogram);
    var happiness_score suicide_rate;
run;

proc corr data=H2015_health_suicide plots=matrix(histogram);
    var happiness_score alcohol_consumption;
run;

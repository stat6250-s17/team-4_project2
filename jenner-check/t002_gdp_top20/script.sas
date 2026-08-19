proc print data=GDP_sorted (obs=20);
	var country region GDP_increase;
run;

proc freq data=top20_GDP_increase;
	table region;
run;

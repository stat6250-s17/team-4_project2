ods graphics off;
proc reg
	data=Happiness_yoy;
    model happiness_score = GDP family life_exp_index freedom trust;
run;
ods graphics on;

proc print data=H2016_sorted_by_hscore(obs=20);
    var country happiness_score;
	label happiness_score="Happiness Score";
run;

title
'Happiness Scores by Country'
;
footnote
'No country scored a perfect score of ten nor was there a country with a zero.'
;
proc sgplot data=H2016_sorted_by_hscore;
    hbar country / response=happiness_score
        categoryorder=respdesc nostatlabel;
	xaxis min=0;
	xaxis max=10;
run;

title;
footnote;

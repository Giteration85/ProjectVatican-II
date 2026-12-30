/* The five insurance applicants from titanic_project_1.sas (Task 5),
   scored twice: your step as written, then with the formula after SET. */
data ins_titanic_passengers;
  infile datalines delimiter='*';
  input pclass Name $ sex Age SibSp Parch Fare Cabin $ Embarked $;
  datalines;
1*Andrew*1*30*0*0*106*NA*Cherbourg*
3*Sarah*2*22*0*0*7*NA*Cherbourg*
3*Kate*2*0*0*0*8**NA*Queenstown*
1*Tina*2*52*1*0*78*D20*Cherbourg*
3*Leo*1*30*0*0*8*NA*Southhampton*
;
run;

data as_written;
  pred_survived = -0.00681*Age + 0.54234*sex - 0.14154*pclass - 0.05872*sibsp + 0.19124;
  set ins_titanic_passengers;
run;

data formula_after_set;
  set ins_titanic_passengers;
  pred_survived = -0.00681*Age + 0.54234*sex - 0.14154*pclass - 0.05872*sibsp + 0.19124;
run;

title 'Formula before SET (as written)';
proc print data=as_written noobs;
  var Name pclass sex Age SibSp pred_survived;
run;

title 'Formula after SET';
proc print data=formula_after_set noobs;
  var Name pclass sex Age SibSp pred_survived;
run;

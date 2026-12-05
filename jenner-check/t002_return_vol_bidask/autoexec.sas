/* cap input rows for the captured run */
options obs=100;

/* stand-in for the upstream stages: a small synthetic CRSP_d (4 stocks x 20 trading days) and a SUV table */
data CRSP_d;
  format date date9.;
  d=mdy(1,1,2020); n=0;
  do while (n<20);
    d+1;
    if weekday(d) in (2,3,4,5,6) then do;
      n+1; date=d;
      do permno=10001 to 10004;
        ret=0.02*sin(n*1.3+permno)+0.004*cos(permno);
        bid=20+permno-10000+0.1*sin(n); ask=bid+0.05+0.01*mod(n+permno,3);
        bidlo=bid-0.1; askhi=ask+0.1;
        output;
      end;
    end;
  end;
  drop d n;
run;
data suv;
  set CRSP_d(keep=date);
  by date;
  if first.date;
  suv=sin(_n_);
  format date date9.;
run;

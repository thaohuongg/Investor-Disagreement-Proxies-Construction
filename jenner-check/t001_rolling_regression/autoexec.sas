/* cap input rows for the captured run */
options obs=100;

/* stand-in for the WRDS CRSP environment: a small synthetic daily file (one stock, 80 trading days) */
libname crsp '.';
data crsp.dsi;
  format date date9.;
  d=mdy(1,1,2020); n=0;
  do while (n<80);
    d+1;
    if weekday(d) in (2,3,4,5,6) then do; date=d; n+1; output; end;
  end;
  keep date;
run;

%macro CrspMerge(s=d,start=,end=,sfvars=,sevars=,filters=);
  data CRSP_d;
    set crsp.dsi;
    permno=10001; shrcd=11; exchcd=1;
    i=_n_;
    ret=0.02*sin(i*1.7)+0.005*cos(i*0.6);
    vol=5000+300*sin(i*0.9)+4000*abs(ret)+50*mod(i*37,11);
    bid=20+0.1*sin(i); ask=bid+0.05+0.01*mod(i,3);
    bidlo=bid-0.1; askhi=ask+0.1;
    shrout=1000; cfacpr=1; cfacshr=1;
    drop i;
  run;
%mend;

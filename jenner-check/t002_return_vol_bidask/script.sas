                      /* STAGE 3: CONSTRUCT RETURN VOLATILITY */

                      /* Return Volatility is calculated as the standard deviation of returns within day */
proc means data=work.crsp_d noprint;
    class date;
    var ret;
    Output out=F1 std= volatility;   
run;

                    /* STAGE 4: CONSTRUCT BID-ASK SPREAD */
                    /* Market Bid-Ask Spread in Percentage is calculated as the average of bid-ask spreads in percentage within day   */

Data BA;
 set work.crsp_d;
 midpoint=coalesce(mean(ask,bid),mean(askhi,bidlo));
 baspread=coalesce(ask-bid, askhi-bidlo)/midpoint;
 run;


 proc means data=work.BA noprint;
    class date;
    var baspread;
    Output out=Bid_ask mean= bid_ask;   
run;

             /* Put Unexplained Trading Volume and Return Volatility into 1 file */
/* *************************************************************************************** */
Data combine;
merge suv F1 Bid_ask ;
by date;
keep volatility date suv bid_ask;
if nmiss(of suv date volatility bid_ask:) then delete;
run;

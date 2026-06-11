/* Caller for rn_hide_code and rn_unhide_code macros
   from Report Scheduler/Macros/ */

/* Inline macro definitions */
%macro rn_hide_code;
    %global rn_mprint rn_mlogic rn_symbolgen;
    %let mprint=%sysfunc(getoption(mprint)); 
    %let mlogic=%sysfunc(getoption(mlogic));
    %let symbolgen=%sysfunc(getoption(symbolgen));
%mend;

%macro rn_unhide_code;
    %Let rn_mprint=%sysfunc(ifc(&rn_mprint.^=, &rn_mprint., ));
    %Let rn_mlogic=%sysfunc(ifc(&rn_mlogic.^=, &rn_mlogic., ));
    %Let rn_symbolgen=%sysfunc(ifc(&rn_symbolgen.^=, &rn_symbolgen., ));
    options &rn_mprint. &rn_mlogic. &rn_symbolgen.;
%mend;

/* Test: save current options with rn_hide_code,
   change them, then restore with rn_unhide_code */
options mprint mlogic symbolgen;
%rn_hide_code;
%put NOTE: Captured options - mprint=&rn_mprint. mlogic=&rn_mlogic.;

options nomprint nomlogic nosymbolgen;
%put NOTE: Options suppressed;

%rn_unhide_code;
%put NOTE: Options restored after rn_unhide_code;

data _null_;
    put 'NOTE: rn_hide_code and rn_unhide_code round-trip complete';
run;

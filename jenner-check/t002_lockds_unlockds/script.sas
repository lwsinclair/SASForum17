/* Caller for RN_LockDS and RN_UnLockDS macros
   from Report Scheduler/Macros/rn_lockds.sas
                         rn_unlockds.sas */

%Macro RN_LockDS(DS=);
    %Put NOTE: Attempting to lock &DS. for exclusive use ;
    %Let ___Syslockcount=0;
    %Let syslckrc=0;
    %Put syslckrc=&syslckrc.;
    %Put NOTE: Lock acquired for &DS.;
%Mend;

%Macro RN_UnLockDS(DS=);
    Lock &DS. Clear;
%Mend;

/* Create a small schedule dataset in WORK */
data work.rn_report_schedule;
    length Report_ID 8 Report_Name $132 Report_Status $30;
    Report_ID = 1; Report_Name = 'Daily Claims';
        Report_Status = 'Success'; output;
    Report_ID = 2; Report_Name = 'Monthly Summary';
        Report_Status = 'Running'; output;
    Report_ID = 3; Report_Name = 'Rates Report';
        Report_Status = 'Failed'; output;
run;

/* Test lock/unlock cycle on the work dataset */
%RN_LockDS(DS=work.rn_report_schedule);

/* Modify under the lock - use a DATA step instead of PROC SQL */
data work.rn_report_schedule;
    set work.rn_report_schedule;
    if Report_ID = 2 then Report_Status = 'Success';
run;

%RN_UnLockDS(DS=work.rn_report_schedule);

proc print data=work.rn_report_schedule noobs;
    title 'Report Schedule after lock/update/unlock cycle';
run;

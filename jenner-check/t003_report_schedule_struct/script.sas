/* Adapted from Report Scheduler/Program 1.sas
   Creates the RN_Report_Schedule control table structure
   using WORK instead of a persistent LIBNAME */

/* Define schedule structure with ATTRIB - adapted from Program 1.sas */
Data work.RN_Report_Schedule ;
    Attrib Report_ID           Length=8
           Report_Name         Length=$132
           Depends_on          Length=$32
           Run_Group           Length=8 
           Run_Layer           Length=8             
           SAS_Program_Package Length=$256
           Log_Location        Length=$256
           Email_Notification  Length=$256
           Trigger             Length=$256
           Flow_Upd_Dtm        Length=8  Format=Datetime22.
           Log_Message         Length=$256 
           Report_Status       Length=$30 
           ;

    /* Sample schedule entries demonstrating the framework */
    Report_ID = 1; Report_Name = 'Termination Report';
        Depends_on = ''; Run_Group = 1; Run_Layer = 1;
        SAS_Program_Package = './Packages/Termination.sas';
        Report_Status = 'Pending'; output;
    Report_ID = 2; Report_Name = 'Emulation Report';
        Depends_on = '1'; Run_Group = 1; Run_Layer = 2;
        SAS_Program_Package = './Packages/Emulation.sas';
        Report_Status = 'Pending'; output;
    Report_ID = 3; Report_Name = 'Claims Report';
        Depends_on = '1|2'; Run_Group = 2; Run_Layer = 1;
        SAS_Program_Package = './Packages/Claims.sas';
        Report_Status = 'Pending'; output;
Run;

proc print data=work.RN_Report_Schedule noobs;
    title 'RN_Report_Schedule - scheduler control table';
    var Report_ID Report_Name Depends_on Run_Group Run_Layer
        Report_Status;
run;

data _null_;
    set work.RN_Report_Schedule;
    put 'NOTE: Report_ID=' Report_ID
        ' Name=' Report_Name
        ' Depends_on=' Depends_on
        ' Layer=' Run_Layer;
run;

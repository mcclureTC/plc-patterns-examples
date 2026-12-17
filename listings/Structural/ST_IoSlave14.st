(*
    ABOUT THIS TYPE
    Not listed on a page. The pages use these names without declaring them, so
    this project declares them here to be able to compile. On a machine they
    would be the I/O image, the HMI variables and the devices of the real
    project.
*)
// Written for this project; not listed on a page.
TYPE ST_IoSlave14 :
STRUCT
    Ch1Error : BOOL;
    Ch1Overrange : BOOL;
    Ch1Underrange : BOOL;
    Ch1Value : INT;
    Ch2Error : BOOL;
    Ch2Overrange : BOOL;
    Ch2Underrange : BOOL;
    Ch2Value : INT;
    InfoState : UINT;
    WcState : BOOL;
END_STRUCT
END_TYPE

(*
    ABOUT THIS VARIABLE LIST
    Not listed on a page. The pages use these names without declaring them, so
    this project declares them here to be able to compile. On a machine they
    would be the I/O image, the HMI variables and the devices of the real
    project.

    Used here by: StrategyMain.
*)
// Written for this project; not listed on a page. The types come from how the pages use each variable.
{attribute 'qualified_only'}
VAR_GLOBAL
    InletFlowPulse : BOOL;
    StartButton     AT %I* : BOOL;
    TankLevel      AT %I* : DINT;           // level sensor process data, 0.1 mm
    TankSensorOk   AT %I* : BOOL;           // the sensor's valid bit; see the project document
    TankValveCoil  AT %Q* : BOOL;
    TankValveOpen  AT %I* : BOOL;
    TankWeightError : BOOL;
    TankWeightRaw : DINT;
END_VAR

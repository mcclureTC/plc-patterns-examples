(*
    ABOUT THIS VARIABLE LIST
    Not listed on a page. The pages use these names without declaring them, so
    this project declares them here to be able to compile. On a machine they
    would be the I/O image, the HMI variables and the devices of the real
    project.

    Used here by: AdapterMain, BridgeMain, CompositeMain, DecoratorMain,
    FacadeMain, MAIN, ProxyMain.
*)
// Written for this project; not listed on a page. The types come from how the pages use each variable.
{attribute 'qualified_only'}
VAR_GLOBAL
    DrainValveCoil AT %Q* : BOOL;
    DrainValveOpen AT %I* : BOOL;
    GripperClosed  AT %I* : BOOL;
    GripperOpen    AT %I* : BOOL;
    GripperValve   AT %Q* : BOOL;
    LiftDown       AT %I* : BOOL;
    LiftUp         AT %I* : BOOL;
    LiftValve      AT %Q* : BOOL;
    PumpActualVelocity : DINT;
    PumpControlWord : WORD;
    PumpStatusWord : WORD;
    PumpTargetVelocity : DINT;
    TankLevel      AT %I* : DINT;           // level sensor process data, 0.1 mm
    TankSensorOk   AT %I* : BOOL;           // the sensor's valid bit; see the project document
    TankValveCoil  AT %Q* : BOOL;
    TankValveOpen  AT %I* : BOOL;
    PressureSensor : ST_IoPressureSensor;
    Slave14 : ST_IoSlave14;
END_VAR

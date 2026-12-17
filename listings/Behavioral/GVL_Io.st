(*
    ABOUT THIS VARIABLE LIST
    From the page "State", section "Structured Text / 6. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/state/

    The real conveyor binds to its I/O through references passed to FB_init.
    It has no cyclic work, so it has no CyclicLogic().

    Used here by: IndexTableMain, NullObjectMain, ObserverMain,
    PermissiveChainMain, PickAndPlaceMain, StateMain.
*)
{attribute 'qualified_only'}    // added for this project: the code uses these names qualified
VAR_GLOBAL  // GVL_Io: link each variable to its terminal in the I/O configuration
    ConveyorRun     AT %Q* : BOOL;
    ConveyorRunning AT %I* : BOOL;
    StartButton     AT %I* : BOOL;
    StopButton      AT %I* : BOOL;
    ResetButton     AT %I* : BOOL;
    // Added for this project: used by other pages in the group, not in the page's listing
    AirPressureOk : BOOL;
    CapHeadDown : BOOL;
    CapHeadUp : BOOL;
    CapHeadValve : BOOL;
    DrainValveCoil AT %Q* : BOOL;
    DrainValveOpen AT %I* : BOOL;
    GripperClosed  AT %I* : BOOL;
    GripperOpen    AT %I* : BOOL;
    GripperValve   AT %Q* : BOOL;
    LiftDown       AT %I* : BOOL;
    LiftUp         AT %I* : BOOL;
    LiftValve      AT %Q* : BOOL;
    SlideIn        AT %I* : BOOL;
    SlideInCoil    AT %Q* : BOOL;
    SlideOut       AT %I* : BOOL;
    SlideOutCoil   AT %Q* : BOOL;
    StackLightAmber : BOOL;
    StackLightRed : BOOL;
    StampDown : BOOL;
    StampUp : BOOL;
    StampValve : BOOL;
    TableInPosition : BOOL;
    TableMotor : BOOL;
    TankLevel      AT %I* : DINT;           // level sensor process data, 0.1 mm
    TankSensorOk   AT %I* : BOOL;           // the sensor's valid bit; see the project document
    TankValveCoil  AT %Q* : BOOL;
    TankValveOpen  AT %I* : BOOL;
END_VAR

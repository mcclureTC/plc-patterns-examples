(*
    ABOUT THIS VARIABLE LIST
    Not listed on a page. The pages use these names without declaring them, so
    this project declares them here to be able to compile. On a machine they
    would be the I/O image, the HMI variables and the devices of the real
    project.
*)
// Devices the pages' programs use without declaring them. Written for this project; not listed on a page.
VAR_GLOBAL
    DrainValve     : SolenoidValve(Output := GVL_Io.DrainValveCoil,
        OpenFeedback := GVL_Io.DrainValveOpen,
        FaultDelay := T#2S);
    TankLevel      : FieldbusLevelSensor(FieldbusLevel := GVL_Io.TankLevel,
        IsCommunicationOk := GVL_Io.TankSensorOk,
        TankHeight := 2000.0);
    TankValve      : SolenoidValve(Output := GVL_Io.TankValveCoil,
        OpenFeedback := GVL_Io.TankValveOpen,
        FaultDelay := T#2S);
    TankFill       : FillSequence(LevelSensor := TankLevel, FillValve := TankValve);
END_VAR

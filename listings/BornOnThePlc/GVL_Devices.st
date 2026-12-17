(*
    ABOUT THIS VARIABLE LIST
    Not listed on a page. The pages use these names without declaring them, so
    this project declares them here to be able to compile. On a machine they
    would be the I/O image, the HMI variables and the devices of the real
    project.
*)
// Devices the pages' programs use without declaring them. Written for this project; not listed on a page.
VAR_GLOBAL
    Slave14Health  : EtherCatSlaveHealth(Name := 'Slave 14 (analog in)',
        WcState := GVL_Io.Slave14.WcState,
        InfoState := GVL_Io.Slave14.InfoState);
    Slave14Sdo    : EcCoeSdoAccess(NetId := GVL_Site.EtherCatMasterNetId, SlaveAddr := 1014);
    Slave14Config : CoeVerification(Name := 'Slave 14 parameters', Sdo := Slave14Sdo,
        Parameters := GVL_Coe.Slave14Parameters, Count := 4);
    TankLevelIn    : AnalogInputChannel(Name := 'Tank level',
        Value := GVL_Io.Slave14.Ch1Value,
        Underrange := GVL_Io.Slave14.Ch1Underrange,
        Overrange := GVL_Io.Slave14.Ch1Overrange,
        Error := GVL_Io.Slave14.Ch1Error,
        FullScale := 32767, Health := Slave14Health);
    LinePressureIn : AnalogInputChannel(Name := 'Line pressure',
        Value := GVL_Io.Slave14.Ch2Value,
        Underrange := GVL_Io.Slave14.Ch2Underrange,
        Overrange := GVL_Io.Slave14.Ch2Overrange,
        Error := GVL_Io.Slave14.Ch2Error,
        FullScale := 32767, Health := Slave14Health);
    Slave14        : SlaveStatus(Name := 'Slave 14 (analog in)',
        Health := Slave14Health, Configuration := Slave14Config,
        Channel1 := TankLevelIn, Channel2 := LinePressureIn);
    DrainValve     : SolenoidValve(Output := GVL_Io.DrainValveCoil,
        OpenFeedback := GVL_Io.DrainValveOpen,
        FaultDelay := T#2S);
    RawLevel       : FieldbusLevelSensor(FieldbusLevel := GVL_Io.TankLevel,
        IsCommunicationOk := GVL_Io.TankSensorOk,
        TankHeight := 2000.0);
    Clock       : TaskClock(CycleTime := LTIME#10MS);
    HeldLevel      : DropoutHold(Inner := RawLevel, Clock := Clock, HoldTime := LTIME#200MS);
    TankLevel      : FilteredLevel(Inner := HeldLevel, FilterGain := 0.1);
    RealTankValve  : SolenoidValve(Output := GVL_Io.TankValveCoil,
        OpenFeedback := GVL_Io.TankValveOpen,
        FaultDelay := T#2S);
    SimTankValve   : SimulatedValve(Name := 'Tank valve', Clock := Clock, TravelTime := LTIME#400MS);
    TankValve      : FillValveRouter(Name := 'Tank valve', Source := GVL_Site.TankValveSource,
        FinalHardware := RealTankValve, SimilarHardware := 0,
        Simulation := SimTankValve, Test := 0);
    LiftCylinder  : SingleSolenoidCylinder(Name := 'Lift', MoveTimeout := T#1S,
        Solenoid := GVL_Io.LiftValve,
        ExtendedSensor := GVL_Io.LiftDown,
        RetractedSensor := GVL_Io.LiftUp);
    PartGripper   : Gripper(Name := 'Gripper', MoveTimeout := T#500MS,
        Solenoid := GVL_Io.GripperValve,
        ExtendedSensor := GVL_Io.GripperClosed,
        RetractedSensor := GVL_Io.GripperOpen);
    SlideCylinder : DoubleSolenoidCylinder(Name := 'Slide', MoveTimeout := T#2S,
        ExtendCoil := GVL_Io.SlideOutCoil,
        RetractCoil := GVL_Io.SlideInCoil,
        ExtendedSensor := GVL_Io.SlideOut,
        RetractedSensor := GVL_Io.SlideIn);
END_VAR

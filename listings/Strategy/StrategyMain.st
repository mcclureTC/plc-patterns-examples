(*
    ABOUT THIS PROGRAM
    From the page "Strategy", section "Structured Text / 5. Choosing a
    strategy".
    https://mccluretc.github.io/DesignPatterns/patterns/strategy/

    What this example shows: Put each way of doing a job in its own function
    block behind one interface, so the caller can choose which one to use,
    batch by batch, without the code that uses it changing.

    Role in the pattern: Client. Chooses a ConcreteStrategy and hands it to
    the Context.

    The choice has to be made somewhere. Like the sensor choice on the
    Open/Closed page, it happens in one place: the program that owns the
    station. The recipe arrives as data:
*)
PROGRAM StrategyMain
VAR
    // Devices: the only place that names real FB types and I/O
    TankLevel       : FieldbusLevelSensor(FieldbusLevel := GVL_Io.TankLevel,
                                          IsCommunicationOk := GVL_Io.TankSensorOk,
                                          TankHeight := 2000.0);
    TankScale       : LoadCellScale(RawWeight := GVL_Io.TankWeightRaw,
                                    Error := GVL_Io.TankWeightError);
    InletFlow       : PulseFlowMeter(PulseInput := GVL_Io.InletFlowPulse,
                                     LitersPerPulse := 0.1);
    TankValve       : SolenoidValve(Output := GVL_Io.TankValveCoil,
                                    OpenFeedback := GVL_Io.TankValveOpen,
                                    FaultDelay := T#2S);

    // One instance of every strategy, declared up front
    ByLevel         : FillByLevel(LevelSensor := TankLevel);
    ByWeight        : FillByWeight(Scale := TankScale, Preact := 1.5);
    ByVolume        : FillByVolume(FlowMeter := InletFlow);

    TankFill        : FillSequence(FillValve := TankValve);
    Recipe          : ST_FillRecipe;           // written by the HMI or recipe system
    Selected        : I_FillStrategy;
    StartButtonEdge : R_TRIG;
END_VAR

StartButtonEdge(CLK := GVL_Io.StartButton);

IF StartButtonEdge.Q THEN
    CASE Recipe.FillMethod OF
        E_FillMethod.ByLevel:  Selected := ByLevel;
        E_FillMethod.ByWeight: Selected := ByWeight;
        E_FillMethod.ByVolume: Selected := ByVolume;
    ELSE
        Selected := 0;                         // no valid method: SelectStrategy refuses
    END_CASE

    IF TankFill.SelectStrategy(Strategy := Selected, Target := Recipe.Target) THEN
        TankFill.Start();
    END_IF
END_IF

InletFlow.CyclicLogic();                       // counts pulses
TankFill.CyclicLogic();
TankValve.CyclicLogic();

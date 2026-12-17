(*
    ABOUT THIS PROGRAM
    From the page "D: Dependency Inversion", section "Applying it / 3. One
    composition root wires everything".
    https://mccluretc.github.io/SOLID/dependency-inversion/

    What this example shows: The Dependency Inversion Principle for IEC
    61131-3: sequences that depend on interfaces, injection with FB_init, and
    a composition root.

    Somewhere, a piece of code has to know the real types and the real I/O.
    Keep that knowledge in one place, at the top of the program. SolenoidValve
    is the one from the Single Responsibility page, with IMPLEMENTS
    I_FillValve added.
*)
PROGRAM FillStationMain
VAR
    // Concrete devices: the only place that names real FB types and I/O
    TankLevel       : FieldbusLevelSensor(FieldbusLevel := GVL_Io.TankLevel,
                                          IsCommunicationOk := GVL_Io.TankSensorOk,
                                          TankHeight := 2000.0);
    TankValve       : SolenoidValve(Output := GVL_Io.TankValveCoil,
                                    OpenFeedback := GVL_Io.TankValveOpen,
                                    FaultDelay := T#2S);

    // High-level logic: knows only the interfaces
    TankFill        : FillSequence(LevelSensor := TankLevel, FillValve := TankValve);

    StartButtonEdge : R_TRIG;
    ResetButtonEdge : R_TRIG;
END_VAR

StartButtonEdge(CLK := GVL_Io.StartButton);
ResetButtonEdge(CLK := GVL_Io.ResetButton);
IF StartButtonEdge.Q THEN
    TankFill.Start();
END_IF
IF ResetButtonEdge.Q THEN
    TankFill.Reset();
END_IF

TankFill.CyclicLogic();      // decide
TankValve.CyclicLogic();     // act: drive the coil, check the feedback

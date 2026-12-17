(*
    ABOUT THIS PROGRAM
    From the page "S: Single Responsibility", section "Applying it".
    https://mccluretc.github.io/SOLID/single-responsibility/

    What this example shows: The Single Responsibility Principle for IEC
    61131-3 function blocks, with a filling-station example in Structured
    Text.

    The status text moves out of the PLC altogether. The HMI shows text for
    CurrentStep and HasFault, using its own text lists and languages. That is
    the operations group's responsibility, in the operations group's tool.

    The pieces are bound to I/O and called in one place, which also fixes the
    call order:
*)
PROGRAM FillStationMain
VAR
    TankLevel       : AnalogLevelSensor(RawValue := GVL_Io.TankLevelRaw,
                                        RawFullScale := 27648,
                                        FilterGain := 0.1);
    TankValve       : SolenoidValve(Output := GVL_Io.TankValveCoil,
                                    OpenFeedback := GVL_Io.TankValveOpen,
                                    FaultDelay := T#2S);
    TankFill        : FillSequence;
    FillLog         : FillLogger;
    StartButtonEdge : R_TRIG;
END_VAR

StartButtonEdge(CLK := GVL_Io.StartButton);
IF StartButtonEdge.Q THEN
    TankFill.Start();
END_IF

TankLevel.CyclicLogic();                        // 1. read

TankFill.Level := TankLevel.Level;              // 2. decide
TankFill.CyclicLogic();

IF TankFill.ShouldOpenValve THEN                // 3. act
    TankValve.Open();
ELSE
    TankValve.Close();
END_IF
TankValve.CyclicLogic();

IF TankFill.IsFillCompleted THEN                // 4. record
    FillLog.Record(FinalLevel := TankLevel.Level);
END_IF

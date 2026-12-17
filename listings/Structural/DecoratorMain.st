(*
    ABOUT THIS PROGRAM
    From the page "Decorator", section "Structured Text / 4. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/decorator/

    What this example shows: Add behavior to a device by wrapping it in a
    block that implements the same interface. Each wrapper adds one thing,
    wrappers stack, and the code that uses the device can't tell how many
    there are.

    The composition root builds each sensor's chain from the inside out, and
    hands the outermost block to the sequence:
*)
PROGRAM DecoratorMain
VAR
    Clock      : TaskClock(CycleTime := LTIME#10MS);

    // The sensor, unchanged, then one decorator per behavior
    RawLevel   : FieldbusLevelSensor(FieldbusLevel := GVL_Io.TankLevel,
                                     IsCommunicationOk := GVL_Io.TankSensorOk,
                                     TankHeight := 2000.0);
    HeldLevel  : DropoutHold(Inner := RawLevel, Clock := Clock, HoldTime := LTIME#200MS);
    TankLevel  : FilteredLevel(Inner := HeldLevel, FilterGain := 0.1);

    TankValve  : SolenoidValve(Output := GVL_Io.TankValveCoil,
                               OpenFeedback := GVL_Io.TankValveOpen,
                               FaultDelay := T#2S);
    TankFill   : FillSequence(LevelSensor := TankLevel, FillValve := TankValve);
END_VAR

Clock.CyclicLogic();

// Inside out: each layer reads the one it wraps after that layer has run
HeldLevel.CyclicLogic();
TankLevel.CyclicLogic();

TankFill.CyclicLogic();
TankValve.CyclicLogic();

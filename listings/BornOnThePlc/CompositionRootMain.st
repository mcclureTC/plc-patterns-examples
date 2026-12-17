(*
    ABOUT THIS PROGRAM
    From the page "Composition root", section "Structured Text / 1. A complete
    root".
    https://mccluretc.github.io/DesignPatterns/patterns/composition-root/

    What this example shows: Declare every instance in one place, at the top
    of the program, and hand each block what it needs from there. Everything
    below that place knows only interfaces. Only the root knows which concrete
    blocks, and which I/O, the machine really has.

    Role in the pattern: Composition root. Declares every instance, and wires
    each one to its dependencies. The injector, in dependency injection terms.

    Read it top to bottom and it tells you what the machine is: which sensor,
    which valves, which permissives, who hears about alarms. None of that is
    in any of the blocks.
*)
PROGRAM CompositionRootMain
VAR
    // Time
    Clock          : TaskClock(CycleTime := LTIME#10MS);

    // Devices: the only place that names concrete types and GVL_Io
    RawLevel       : FieldbusLevelSensor(FieldbusLevel := GVL_Io.TankLevel,
                                         IsCommunicationOk := GVL_Io.TankSensorOk,
                                         TankHeight := 2000.0);
    HeldLevel      : DropoutHold(Inner := RawLevel, Clock := Clock, HoldTime := LTIME#200MS);
    TankLevel      : FilteredLevel(Inner := HeldLevel, FilterGain := 0.1);
    TankValve      : SolenoidValve(Output := GVL_Io.TankValveCoil,
                                   OpenFeedback := GVL_Io.TankValveOpen,
                                   FaultDelay := T#2S);
    DrainValve     : SolenoidValve(Output := GVL_Io.DrainValveCoil,
                                   OpenFeedback := GVL_Io.DrainValveOpen,
                                   FaultDelay := T#2S);

    // Logic: knows only interfaces
    TankFill       : FillSequence(LevelSensor := TankLevel, FillValve := TankValve);

    // Fill permissives, declared from the end of the chain
    FillValveOk    : NoFaultPermissive(Next := 0, Device := TankValve);
    TankNotFull    : LevelBelowPermissive(Next := FillValveOk, Level := TankLevel,
                                          MaxLevel := 95.0, Name := 'Tank');
    DrainClosed    : ValveClosedPermissive(Next := TankNotFull, Valve := DrainValve);
    AirPressure    : SignalPermissive(Next := DrainClosed, Signal := GVL_Io.AirPressureOk,
                                      Reason := 'Air pressure is low');

    // Alarms
    Alarms         : AlarmWatcher(Clock := Clock);
    Lamp           : StackLight(Red := GVL_Io.StackLightRed, Amber := GVL_Io.StackLightAmber);
    History        : AlarmHistory;

    // HMI requests, and the wiring check
    StartEdge      : R_TRIG;
    ResetEdge      : R_TRIG;
    FillPermission : ST_Permission;
    Wired          : BOOL;
    WiredOk        : BOOL;
END_VAR

// Wire: once, on the first scan
IF NOT Wired THEN
    Wired := TRUE;
    WiredOk := Alarms.Subscribe(Listener := Lamp);
    WiredOk := Alarms.Subscribe(Listener := History) AND WiredOk;
    WiredOk := Alarms.Watch(Device := TankValve, Severity := E_Severity.Error) AND WiredOk;
    WiredOk := Alarms.Watch(Device := DrainValve, Severity := E_Severity.Warning) AND WiredOk;
END_IF
GVL_Hmi.IsWiringOk := WiredOk;

// Read
Clock.CyclicLogic();
HeldLevel.CyclicLogic();
TankLevel.CyclicLogic();

// Decide
FillPermission := AirPressure.Evaluate();
GVL_Hmi.FillBlockedReason := FillPermission.Reason;
StartEdge(CLK := GVL_Hmi.StartFillPressed);
ResetEdge(CLK := GVL_Hmi.ResetPressed);
IF StartEdge.Q AND FillPermission.IsAllowed THEN
    TankFill.Start();
END_IF
IF ResetEdge.Q THEN
    TankFill.Reset();
END_IF
TankFill.CyclicLogic();

// Act
TankValve.CyclicLogic();
DrainValve.CyclicLogic();

// Report
Alarms.CyclicLogic();

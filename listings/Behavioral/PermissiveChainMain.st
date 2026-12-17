(*
    ABOUT THIS PROGRAM
    From the page "Chain of Responsibility", section "Structured Text / 4.
    Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/chain-of-responsibility/

    What this example shows: Pass a question along a line of blocks, each of
    which either answers it or hands it to the next. The caller asks the first
    one, and doesn't know how many there are or which one will answer.

    Role in the pattern: Client. Sends the request to the first handler, and
    gets one answer.

    Each link is given the link after it, so the chain is declared from its
    end: as everywhere on this site, a block is declared before it's passed to
    another. Read the four declarations from the bottom up to read the chain
    in order.

    To see the question travel, step through one evaluation with the tank at
    97 %. The same Evaluate() runs on each link in turn, so watch the call
    stack grow one link at a time, and the editor's THIS^ change, until a link
    refuses and the answer comes back up.
*)
PROGRAM PermissiveChainMain
VAR
    TankLevel      : FieldbusLevelSensor(FieldbusLevel := GVL_Io.TankLevel,
                                         IsCommunicationOk := GVL_Io.TankSensorOk,
                                         TankHeight := 2000.0);
    TankValve      : SolenoidValve(Output := GVL_Io.TankValveCoil,
                                   OpenFeedback := GVL_Io.TankValveOpen,
                                   FaultDelay := T#2S);
    DrainValve     : SolenoidValve(Output := GVL_Io.DrainValveCoil,
                                   OpenFeedback := GVL_Io.DrainValveOpen,
                                   FaultDelay := T#2S);

    // The fill permissives, declared from the end of the chain to its start
    FillValveOk    : NoFaultPermissive(Next := 0, Device := TankValve);
    TankNotFull    : LevelBelowPermissive(Next := FillValveOk, Level := TankLevel,
                                          MaxLevel := 95.0, Name := 'Tank');
    DrainClosed    : ValveClosedPermissive(Next := TankNotFull, Valve := DrainValve);
    AirPressure    : SignalPermissive(Next := DrainClosed, Signal := GVL_Io.AirPressureOk,
                                      Reason := 'Air pressure is low');

    TankFill       : FillSequence(LevelSensor := TankLevel, FillValve := TankValve);
    FillPermission : ST_Permission;
END_VAR

TankValve.CyclicLogic();
DrainValve.CyclicLogic();

FillPermission := AirPressure.Evaluate();       // ask the start of the chain
GVL_Hmi.FillBlockedReason := FillPermission.Reason;
IF GVL_Hmi.StartFillPressed AND FillPermission.IsAllowed THEN
    TankFill.Start();
END_IF
TankFill.CyclicLogic();

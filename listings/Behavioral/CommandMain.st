(*
    ABOUT THIS PROGRAM
    From the page "Command", section "Structured Text / 4. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/command/

    What this example shows: Turn a request into an object. Once a request is
    an object, it can be queued, run later, refused, aborted, logged and
    tested, by code that doesn't know what the request does.

    Role in the pattern: Client. Creates each ConcreteCommand with its
    Receivers, and hands commands to the Invoker.

    The composition root is the only place that knows which button means which
    command. The HMI's status line reads Service.CurrentName,
    Service.WaitingCount and the Last… properties.

    In a real project these commands would be passed the valves through the
    Proxy page's GuardedValve, with the service screen as a caller of its own,
    so a command can't open a valve while the fill sequence owns it.
*)
PROGRAM CommandMain
VAR
    Clock      : TaskClock(CycleTime := LTIME#10MS);
    // ... TankLevel, TankValve and DrainValve as on the earlier pages

    DrainTank  : DrainTankCommand(DrainValve := DrainValve, Level := TankLevel,
                                  Clock := Clock, Timeout := LTIME#5M);
    FlushLine  : FlushLineCommand(FillValve := TankValve, DrainValve := DrainValve,
                                  Clock := Clock, Duration := LTIME#30S);
    Refill     : RefillCommand(FillValve := TankValve, Level := TankLevel,
                               Clock := Clock, Target := 80.0, Timeout := LTIME#10M);
    Service    : CommandRunner;
END_VAR

Clock.CyclicLogic();

IF GVL_Hmi.DrainPressed THEN
    GVL_Hmi.DrainPressed := FALSE;
    GVL_Hmi.WasQueued := Service.Enqueue(Command := DrainTank);
END_IF
IF GVL_Hmi.FlushPressed THEN
    GVL_Hmi.FlushPressed := FALSE;
    GVL_Hmi.WasQueued := Service.Enqueue(Command := FlushLine);
END_IF
IF GVL_Hmi.RefillPressed THEN
    GVL_Hmi.RefillPressed := FALSE;
    GVL_Hmi.WasQueued := Service.Enqueue(Command := Refill);
END_IF
IF GVL_Hmi.AbortPressed THEN
    GVL_Hmi.AbortPressed := FALSE;
    Service.AbortAll();
END_IF

Service.CyclicLogic();
TankValve.CyclicLogic();
DrainValve.CyclicLogic();

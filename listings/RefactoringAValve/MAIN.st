(*
    ABOUT THIS PROGRAM
    From the page "Refactoring: one valve, three kinds", section "Step 5: Wire
    the machine".
    https://mccluretc.github.io/GettingStarted/refactoring-a-valve/

    What this example shows: A block does its job well. Then a slightly
    different version is needed, and then another. Most code goes one of two
    ways from there: the original block grows a flag for every variant until
    it does everything, or it gets copied, and each copy gets its own changes.
    This example follows one valve down both roads, and then refactors it, one
    safe step at a time, into code that takes the next variant without
    touching the ones that work.

    The machine's composition root declares each valve with the position check
    it has:
*)
PROGRAM MAIN
VAR
    Clock              : TaskClock(CycleTime := LTIME#10MS);    // the task's cycle time

    TankValveSwitch    : OpenSwitchPosition(OpenSwitch := GVL_Io.TankValveOpen);
    TankValve          : SolenoidValve(Output := GVL_Io.TankValveCoil, Position := TankValveSwitch, Clock := Clock);

    DrainValveTravel   : NoSwitchPosition;
    DrainValve         : SolenoidValve(Output := GVL_Io.DrainValveCoil, Position := DrainValveTravel, Clock := Clock);

    RinseValveSwitches : TwoSwitchPosition(OpenSwitch := GVL_Io.RinseValveOpen,
                                           ClosedSwitch := GVL_Io.RinseValveClosed);
    RinseValve         : SolenoidValve(Output := GVL_Io.RinseValveCoil, Position := RinseValveSwitches, Clock := Clock);
END_VAR

Clock.CyclicLogic();
TankValve.CyclicLogic();
DrainValve.CyclicLogic();
RinseValve.CyclicLogic();

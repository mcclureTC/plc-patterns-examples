(*
    ABOUT THIS PROGRAM
    From the page "State", section "Structured Text / 6. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/state/

    What this example shows: Give each machine state its own function block,
    so that what a state does and when it leaves are kept together in one
    place.

    Role in the pattern: Client. Commands the Context, and never sees a state.

    The main program is the composition root: the one place that names
    concrete types, binds them to I/O and calls them in order. Programs are
    not function blocks, so the rules about bodies don't apply here.
*)
PROGRAM StateMain
VAR
    InfeedConveyor  : BeltConveyor(RunOutput := GVL_Io.ConveyorRun,
                                   RunningFeedback := GVL_Io.ConveyorRunning);
    Mode            : MachineMode(Conveyor := InfeedConveyor);
    StartButtonEdge : R_TRIG;
    StopButtonEdge  : R_TRIG;
    ResetButtonEdge : R_TRIG;
END_VAR

StartButtonEdge(CLK := GVL_Io.StartButton);
StopButtonEdge(CLK := GVL_Io.StopButton);
ResetButtonEdge(CLK := GVL_Io.ResetButton);

IF StartButtonEdge.Q THEN
    Mode.Start();
END_IF
IF StopButtonEdge.Q THEN
    Mode.Stop();
END_IF
IF ResetButtonEdge.Q THEN
    Mode.Reset();
END_IF

Mode.SetFaultActive(IsActive := GVL_Machine.AnyFaultActive);   // from your alarm handling
Mode.CyclicLogic();

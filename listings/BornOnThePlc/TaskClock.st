(*
    ABOUT THIS BLOCK
    From the page "Testing time", section "3. Inject a clock / The machine's
    clock".
    https://mccluretc.github.io/Testing/testing-time/
    This copy is the complete version, from the BottleFiller machine example.

    The real clock advances once per scan. The simplest version adds the
    task's cycle time; the composition root declares one and passes it to
    everything that needs time:

    Used here by: CompositionRootMain, GVL_Devices, HandshakeMain, LineMain,
    SimulationMain.
*)
FUNCTION_BLOCK TaskClock IMPLEMENTS I_Clock
VAR
    _CycleTime : LTIME;
    _Now       : LTIME;
END_VAR
(*
    TaskClock

    Advances by the task's cycle time on every CyclicLogic() call. Call it
    once per scan, first, before anything that reads Now.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    CycleTime    : LTIME;
END_VAR
_CycleTime := CycleTime;

METHOD PUBLIC CyclicLogic
_Now := _Now + _CycleTime;

PROPERTY PUBLIC Now : LTIME
GET: Now := _Now;

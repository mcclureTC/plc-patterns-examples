(*
    ABOUT THIS BLOCK
    From the page "Refactoring: one valve, three kinds", section "Two more
    kinds of valve / The copy way: one block per kind".
    https://mccluretc.github.io/GettingStarted/refactoring-a-valve/

    The other quick change leaves the original alone. Copy SolenoidValve
    twice, rename the copies, and change what's different. The drain valve's
    copy loses its switch:

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK SolenoidValveNoSwitch
VAR
    _Output        : REFERENCE TO BOOL;
    _Clock         : I_Clock;
    _IsConfigured  : BOOL;
    _CommandedOpen : BOOL;
    _CommandedAt   : LTIME;
    _HasFault      : BOOL;
    _FaultDelay    : LTIME := LTIME#2S;
    _TravelTime    : LTIME := LTIME#1S;
END_VAR
(*
    SolenoidValveNoSwitch

    Copied from SolenoidValve. No switch: open once the travel time has passed.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Output       : REFERENCE TO BOOL;
    Clock        : I_Clock;
END_VAR
_Output REF= Output;
_Clock := Clock;
_IsConfigured := __ISVALIDREF(Output) AND Clock <> 0;

METHOD PRIVATE IsInPosition : BOOL
IsInPosition := (_Clock.Now - _CommandedAt) >= _TravelTime;

// Open, Close, Reset, CyclicLogic, SetCommand, IsOpen, IsClosed, HasFault:
// copied from SolenoidValve, unchanged

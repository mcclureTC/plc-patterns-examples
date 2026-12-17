(*
    ABOUT THIS BLOCK
    From the page "Contract tests", section "The contract, as tests / IsOpen
    means confirmed".
    https://mccluretc.github.io/Testing/contract-tests/

    _Valve := _Rig.Valve; takes the interface into a local first. A property
    is a method call, and you can't call a method on the result of another
    call in one expression.

    This is the test the cheap valve on the Liskov page fails. Its IsOpen
    returns _Command, so it's TRUE the moment Open() returns.

    Used here by: ValveContractTests.
*)
FUNCTION_BLOCK ValveDoesNotClaimOpenEarlyTest EXTENDS TestBase
VAR
    _Rig   : I_ValveRig;
    _Valve : I_FillValve;
END_VAR
(*
    ValveDoesNotClaimOpenEarlyTest

    Contract of I_FillValve: IsOpen is TRUE only when the valve is confirmed
    open, so never in the scan Open() is called.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Rig          : I_ValveRig;
END_VAR
_Rig := Rig;

METHOD PUBLIC Run
IF _Rig = 0 THEN
    RETURN;                        // no checks recorded, so HasPassed stays FALSE
END_IF
_Valve := _Rig.Valve;

_Rig.CyclicLogic();                // one scan at rest
_Valve.Open();
Check(NOT _Valve.IsOpen, 'IsOpen is not TRUE in the scan Open() is called');

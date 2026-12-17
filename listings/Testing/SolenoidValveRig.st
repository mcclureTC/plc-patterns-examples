(*
    ABOUT THIS BLOCK
    From the page "Contract tests", section "Giving the test a valve, and its
    world".
    https://mccluretc.github.io/Testing/contract-tests/

    The rig for the SolenoidValve binds the valve's I/O to its own variables,
    the cheapest double, and plays a healthy valve whose switch follows the
    coil:

    Used here by: ValveContractTests.
*)
FUNCTION_BLOCK SolenoidValveRig IMPLEMENTS I_ValveRig
VAR
    _Coil     : BOOL;
    _Feedback : BOOL;
    _Valve    : SolenoidValve(Output := _Coil, OpenFeedback := _Feedback, FaultDelay := T#10S);
END_VAR
(*
    SolenoidValveRig

    A SolenoidValve whose feedback switch follows its coil one scan later.
*)

METHOD PUBLIC CyclicLogic
_Valve.CyclicLogic();
_Feedback := _Coil;

PROPERTY PUBLIC Valve : I_FillValve
GET: Valve := _Valve;

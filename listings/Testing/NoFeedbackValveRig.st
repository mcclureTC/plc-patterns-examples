(*
    ABOUT THIS BLOCK
    From the page "Contract tests", section "Giving the test a valve, and its
    world".
    https://mccluretc.github.io/Testing/contract-tests/

    The rig for the NoFeedbackValve (Supporting code) has no switch to move.
    It gives the valve a travel time of zero, so the test doesn't wait for one
    (testing time):

    Used here by: ValveContractTests.
*)
FUNCTION_BLOCK NoFeedbackValveRig IMPLEMENTS I_ValveRig
VAR
    _Coil  : BOOL;
    _Valve : NoFeedbackValve(Output := _Coil, TravelTime := T#0S);
END_VAR
(*
    NoFeedbackValveRig

    A NoFeedbackValve with an instant travel time.
*)

METHOD PUBLIC CyclicLogic
_Valve.CyclicLogic();

PROPERTY PUBLIC Valve : I_FillValve
GET: Valve := _Valve;

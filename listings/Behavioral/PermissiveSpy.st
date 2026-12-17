(*
    ABOUT THIS BLOCK
    From the page "Chain of Responsibility", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/chain-of-responsibility/

    The chain's behavior lives in PermissiveLink, and is tested through one
    real link with a spy as its next link. A spy that counts its calls shows
    whether the question was passed on.

    Used here by: FirstRefusalAnswersForTheChainTest.
*)
FUNCTION_BLOCK PermissiveSpy IMPLEMENTS I_Permissive
VAR
    _Calls  : UINT;
    _Answer : ST_Permission := (IsAllowed := TRUE);
END_VAR
(*
    PermissiveSpy

    Counts Evaluate() calls, and answers whatever it was told to.
    Allows until Refuse() is called.
*)

METHOD PUBLIC Evaluate : ST_Permission
_Calls := _Calls + 1;
Evaluate := _Answer;

METHOD PUBLIC Refuse
VAR_INPUT
    Reason : STRING(80);
END_VAR
_Answer.IsAllowed := FALSE;
_Answer.Reason := Reason;

PROPERTY PUBLIC Calls : UINT
GET: Calls := _Calls;

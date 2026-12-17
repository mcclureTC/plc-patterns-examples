(*
    ABOUT THIS BLOCK
    From the page "Chain of Responsibility", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/chain-of-responsibility/

    The chain's behavior lives in PermissiveLink, and is tested through one
    real link with a spy as its next link. A spy that counts its calls shows
    whether the question was passed on.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK FirstRefusalAnswersForTheChainTest EXTENDS TestBase
VAR
    _AirOk  : BOOL;
    _Rest   : PermissiveSpy;
    _Air    : SignalPermissive(Next := _Rest, Signal := _AirOk,
                               Reason := 'Air pressure is low');
    _Answer : ST_Permission;
END_VAR
(*
    FirstRefusalAnswersForTheChainTest

    A refusing link answers for the chain and doesn't ask the next one.
    A passing link hands the question on, and the next link's answer is
    the chain's.
*)

METHOD PUBLIC Run
// A refusal answers, and the rest of the chain isn't asked
_AirOk := FALSE;
_Answer := _Air.Evaluate();
Check(NOT _Answer.IsAllowed, 'low air pressure refuses');
Check(_Answer.Reason = 'Air pressure is low', 'the reason is the refusing link$'s');
Check(_Rest.Calls = 0, 'the next link is not asked');

// A pass hands the question on
_AirOk := TRUE;
_Answer := _Air.Evaluate();
Check(_Answer.IsAllowed AND _Rest.Calls = 1, 'with air pressure, the next link answers: allowed');

// A later refusal reaches the caller unchanged
_Rest.Refuse(Reason := 'Drain valve is not closed');
_Answer := _Air.Evaluate();
Check(NOT _Answer.IsAllowed AND _Answer.Reason = 'Drain valve is not closed',
      'a refusal further down the chain reaches the caller');

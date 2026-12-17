(*
    ABOUT THIS BLOCK
    From the page "Stacks", section "Testing it".
    https://mccluretc.github.io/Collections/stacks/

    Companion tests: the fifth Push() is refused and the stack still pops the
    four it kept; and Clear() leaves Pop() returning Undefined.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK ReturnStackReturnsInReverseOrderTest EXTENDS TestBase
VAR
    _Returns : ReturnStack;
    _Step    : E_CleanStep;
END_VAR
(*
    ReturnStackReturnsInReverseOrderTest

    Steps come back newest first, a full stack refuses, and an empty one
    returns Undefined.
*)

METHOD PUBLIC Run
Check(_Returns.Push(ReturnTo := E_CleanStep.RinseLines), 'the first return is kept');
Check(_Returns.Push(ReturnTo := E_CleanStep.DrainTank), 'a nested return is kept');

_Step := _Returns.Pop();
Check(_Step = E_CleanStep.DrainTank, 'the newest return comes back first');
_Step := _Returns.Pop();
Check(_Step = E_CleanStep.RinseLines, 'then the one before it');
_Step := _Returns.Pop();
Check(_Step = E_CleanStep.Undefined, 'an empty stack returns Undefined');

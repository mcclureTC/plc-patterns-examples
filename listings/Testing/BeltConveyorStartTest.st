(*
    ABOUT THIS BLOCK
    From the page "Test doubles", section "The cheapest double: a variable".
    https://mccluretc.github.io/Testing/test-doubles/

    Blocks that receive their I/O as references through FB_init don't need a
    double for their I/O at all. The test declares ordinary variables and
    binds the block to them:

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK BeltConveyorStartTest EXTENDS TestBase
VAR
    _RunOutput       : BOOL;
    _RunningFeedback : BOOL;
    _Conveyor        : BeltConveyor(RunOutput := _RunOutput,
                                    RunningFeedback := _RunningFeedback);
END_VAR
(*
    BeltConveyorStartTest

    Start() energizes the run output; IsRunning follows the feedback.
*)

METHOD PUBLIC Run
_Conveyor.Start();
Check(_RunOutput, 'Start() energizes the run output');
Check(NOT _Conveyor.IsRunning, 'not running until the feedback confirms');

_RunningFeedback := TRUE;                     // the contactor pulls in
Check(_Conveyor.IsRunning, 'running once the feedback confirms');

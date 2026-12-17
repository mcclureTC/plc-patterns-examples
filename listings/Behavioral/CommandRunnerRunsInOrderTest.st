(*
    ABOUT THIS BLOCK
    From the page "Command", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/command/

    The two layers test separately. The runner is tested with commands that do
    nothing but take a set number of scans, and the commands are tested with
    fake devices and a fake clock.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK CommandRunnerRunsInOrderTest EXTENDS TestBase
VAR
    _First  : CommandSpy(Name := 'First', Scans := 3);
    _Second : CommandSpy(Name := 'Second', Scans := 3);
    _Runner : CommandRunner;
    _Scan   : INT;
END_VAR
(*
    CommandRunnerRunsInOrderTest

    Commands run one at a time, in the order queued; the same command
    can't be queued twice.
*)

METHOD PUBLIC Run
// Arrange
Check(_Runner.Enqueue(Command := _First), 'the first command is accepted');
Check(_Runner.Enqueue(Command := _Second), 'the second command is accepted');
Check(NOT _Runner.Enqueue(Command := _First), 'a command already queued is refused');

// Act and assert: while the first runs, the second waits
_Runner.CyclicLogic();
Check(_Runner.CurrentName = 'First', 'the first command queued runs first');
Check(_Second.StartCalls = 0, 'the second command waits');

FOR _Scan := 1 TO 10 DO
    _Runner.CyclicLogic();
END_FOR
Check(_First.StartCalls = 1 AND _Second.StartCalls = 1, 'each command is started exactly once');
Check(NOT _Runner.IsBusy, 'the runner is idle when the queue is empty');
Check(_Runner.LastName = 'Second', 'the last command recorded is the second');

(*
    ABOUT THIS BLOCK
    From the page "Testing time", section "3. Inject a clock / The test's
    clock".
    https://mccluretc.github.io/Testing/testing-time/

    Now the test can check both sides of the boundary, exactly, without
    waiting:

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK DeadlineExpiresOnTimeTest EXTENDS TestBase
VAR
    _Clock    : FakeClock;
    _Deadline : Deadline(Clock := _Clock);
END_VAR
(*
    DeadlineExpiresOnTimeTest

    A five-second deadline has not expired at 4.999 s, and has at 5 s.
*)

METHOD PUBLIC Run
_Deadline.Arm(Duration := LTIME#5S);

_Clock.Advance(Duration := LTIME#4S999MS);
Check(NOT _Deadline.IsExpired, 'not expired 1 ms before the deadline');

_Clock.Advance(Duration := LTIME#1MS);
Check(_Deadline.IsExpired, 'expired exactly at the deadline');

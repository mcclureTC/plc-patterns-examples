(*
    ABOUT THIS BLOCK
    From the page "Testing time", section "3. Inject a clock".
    https://mccluretc.github.io/Testing/testing-time/

    A block that needs a deadline records when it started and compares:

    Used here by: DeadlineExpiresOnTimeTest.
*)
FUNCTION_BLOCK Deadline
VAR
    _Clock     : I_Clock;
    _StartedAt : LTIME;
    _Duration  : LTIME;
    _IsArmed   : BOOL;
END_VAR
(*
    Deadline

    Expires a set duration after Arm(), measured on the injected clock.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Clock        : I_Clock;
END_VAR
_Clock := Clock;

METHOD PUBLIC Arm
VAR_INPUT
    Duration : LTIME;
END_VAR
IF _Clock <> 0 THEN
    _StartedAt := _Clock.Now;
    _Duration := Duration;
    _IsArmed := TRUE;
END_IF

METHOD PUBLIC Disarm
_IsArmed := FALSE;

PROPERTY PUBLIC IsExpired : BOOL
GET: IsExpired := _IsArmed AND_THEN ((_Clock.Now - _StartedAt) >= _Duration);

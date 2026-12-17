(*
    ABOUT THIS BLOCK
    From the page "Decorator", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/decorator/

    Decorators are among the easiest blocks to test. Each one wraps an
    interface, so the test gives it a stub: the SimulatedLevelSensor from the
    Open/Closed page already lets a test set the level and the validity.
    DropoutHold also gets a FakeClock, so the test checks the exact hold time
    without waiting for it. These tests use the shared TestBase.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK DropoutHoldRidesThroughShortDropoutsTest EXTENDS TestBase
VAR
    _Sensor : SimulatedLevelSensor;
    _Clock  : FakeClock;
    _Hold   : DropoutHold(Inner := _Sensor, Clock := _Clock, HoldTime := LTIME#200MS);
END_VAR
(*
    DropoutHoldRidesThroughShortDropoutsTest

    A dropout shorter than the hold time is invisible to the client; one
    that lasts the full hold time is not.
*)

METHOD PUBLIC Run
// Arrange: a good reading
_Sensor.SetLevel(Value := 42.0);
_Sensor.SetValid(Value := TRUE);
_Hold.CyclicLogic();
Check(_Hold.IsValid AND _Hold.Level = 42.0, 'passes a good reading through');

// Act: the sensor drops out
_Sensor.SetValid(Value := FALSE);
_Sensor.SetLevel(Value := 0.0);
_Hold.CyclicLogic();
Check(_Hold.IsValid AND _Hold.Level = 42.0, 'holds the last good level when the sensor drops out');
Check(_Hold.IsHolding, 'reports that it is holding');

_Clock.Advance(Duration := LTIME#199MS);
_Hold.CyclicLogic();
Check(_Hold.IsValid, 'still valid 1 ms before the hold time');

_Clock.Advance(Duration := LTIME#1MS);
_Hold.CyclicLogic();
Check(NOT _Hold.IsValid, 'invalid once the hold time has passed');

// The sensor comes back
_Sensor.SetValid(Value := TRUE);
_Sensor.SetLevel(Value := 43.0);
_Hold.CyclicLogic();
Check(_Hold.IsValid AND _Hold.Level = 43.0, 'follows the sensor again when it returns');
Check(NOT _Hold.IsHolding, 'no longer holding');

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
FUNCTION_BLOCK FilteredLevelSeedsAfterDropoutTest EXTENDS TestBase
VAR
    _Sensor : SimulatedLevelSensor;
    _Filter : FilteredLevel(Inner := _Sensor, FilterGain := 0.1);
END_VAR
(*
    FilteredLevelSeedsAfterDropoutTest

    The filter starts from the first good reading, not from zero, both at
    power-up and after the sensor has been invalid.
*)

METHOD PUBLIC Run
_Sensor.SetLevel(Value := 60.0);
_Filter.CyclicLogic();
Check(_Filter.Level = 60.0, 'starts from the first reading, not from zero');

_Sensor.SetLevel(Value := 70.0);
_Filter.CyclicLogic();
Check(_Filter.Level > 60.0 AND _Filter.Level < 70.0, 'moves part of the way toward a new reading');

_Sensor.SetValid(Value := FALSE);
_Filter.CyclicLogic();
Check(NOT _Filter.IsValid, 'passes invalid through');

_Sensor.SetValid(Value := TRUE);
_Sensor.SetLevel(Value := 20.0);
_Filter.CyclicLogic();
Check(_Filter.IsValid AND _Filter.Level = 20.0, 'starts again from the first good reading after a dropout');

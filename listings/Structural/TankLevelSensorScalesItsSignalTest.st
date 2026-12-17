(*
    ABOUT THIS BLOCK
    From the page "Bridge", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/bridge/

    Each family is tested on its own. A device is tested with
    SimulatedAnalogInput, so the test sets a fraction and checks the unit:

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK TankLevelSensorScalesItsSignalTest EXTENDS TestBase
VAR
    _Input : SimulatedAnalogInput;
    _Tank  : TankLevelSensor(Input := _Input, EmptyAt := 0.1, FullAt := 0.9);
END_VAR
(*
    TankLevelSensorScalesItsSignalTest

    The level follows the signal between the empty and full points, is
    limited outside them, and is invalid when the signal is.
*)

METHOD PUBLIC Run
_Input.SetValid(IsValid := TRUE);

_Input.SetFraction(Fraction := 0.5);
Check(ABS(_Tank.Level - 50.0) < 0.01, 'halfway between empty and full is 50 %');

_Input.SetFraction(Fraction := 0.05);
Check(_Tank.Level = 0.0, 'below the empty point is 0 %, not negative');

_Input.SetFraction(Fraction := 0.95);
Check(_Tank.Level = 100.0, 'above the full point is 100 %');

_Input.SetValid(IsValid := FALSE);
Check(NOT _Tank.IsValid, 'an invalid signal makes an invalid level');

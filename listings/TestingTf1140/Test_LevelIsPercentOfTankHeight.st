(*
    ABOUT THIS BLOCK
    From the page "Intro to unit testing", section "A first test case".
    https://mccluretc.github.io/Testing/intro-unit-testing/

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
{ attribute 'Name'     := 'The level is the reading as a percentage of the tank height' }
{ attribute 'Category' := 'Filling station/Level sensor' }
{ attribute 'Timeout'  := 't#5s' }
FUNCTION_BLOCK Test_LevelIsPercentOfTankHeight EXTENDS FB_TestCaseBase
VAR
    _Reading           : DINT;      // what the sensor sends, in 0.1 mm
    _IsCommunicationOk : BOOL;
    _Sensor            : FieldbusLevelSensor(FieldbusLevel := _Reading,
                                             IsCommunicationOk := _IsCommunicationOk,
                                             TankHeight := 2000.0);
END_VAR
(*
    Test_LevelIsPercentOfTankHeight

    A reading of 1200.0 mm in a 2000 mm tank is reported as 60 %.
*)

// Arrange: a sensor that is communicating
_IsCommunicationOk := TRUE;

// Act: it reports 1200.0 mm
_Reading := 12000;

// Assert
AssertAbsEqual(fActual := _Sensor.Level, fExpected := 60.0, fTolerance := 0.001,
               sMessage := 'a reading of 1200 mm in a 2000 mm tank is 60 %');
Succeed();

METHOD PUBLIC CleanUp : BOOL
CleanUp := TRUE;                    // nothing to release; required for Fast Mode

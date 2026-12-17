(*
    ABOUT THIS BLOCK
    From the page "Your first tests, part by part", section "Test 3: the same
    counter, written as an object".
    https://mccluretc.github.io/Testing/first-tests/

    And the same test:

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
{ attribute 'Name'     := 'Each part is counted once, however long the sensor is on (object)' }
{ attribute 'Category' := 'Basics/Counting' }
FUNCTION_BLOCK Test_CounterCountsParts EXTENDS FB_TestCaseBase
VAR
    _Sensor   : BOOL;
    _Counter  : PartCounter(PartSensor := _Sensor);
    _Actual   : DINT;
    _Expected : DINT;
END_VAR

// Arrange: count from zero, with the sensor clear
_Sensor := FALSE;
_Counter.CyclicLogic();
_Counter.Reset();

// Act: two parts pass; the second keeps the sensor on for two scans
_Sensor := TRUE;  _Counter.CyclicLogic();     // part 1 arrives
_Sensor := FALSE; _Counter.CyclicLogic();     // part 1 has gone
_Sensor := TRUE;  _Counter.CyclicLogic();     // part 2 arrives
_Counter.CyclicLogic();                       // part 2 is still there

// Assert
_Actual := _Counter.Count;
_Expected := 2;
AssertEqual(anyActual := _Actual, anyExpected := _Expected, sMessage := 'two parts are counted');
Succeed();

METHOD PUBLIC CleanUp : BOOL
CleanUp := TRUE;

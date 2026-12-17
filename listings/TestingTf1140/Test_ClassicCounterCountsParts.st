(*
    ABOUT THIS BLOCK
    From the page "Your first tests, part by part", section "Test 2: a classic
    function block".
    https://mccluretc.github.io/Testing/first-tests/

    The test lets two parts pass, the second one slowly, and checks that two
    were counted:

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
{ attribute 'Name'     := 'Each part is counted once, however long the sensor is on' }
{ attribute 'Category' := 'Basics/Counting' }
FUNCTION_BLOCK Test_ClassicCounterCountsParts EXTENDS FB_TestCaseBase
VAR
    _Counter  : ClassicPartCounter;
    _Actual   : DINT;
    _Expected : DINT;
END_VAR

// Arrange: count from zero, with the sensor clear
_Counter(PartSensor := FALSE, Reset := TRUE);
_Counter(PartSensor := FALSE, Reset := FALSE);

// Act: two parts pass; the second keeps the sensor on for two scans
_Counter(PartSensor := TRUE);       // part 1 arrives
_Counter(PartSensor := FALSE);      // part 1 has gone
_Counter(PartSensor := TRUE);       // part 2 arrives
_Counter(PartSensor := TRUE);       // part 2 is still there

// Assert
_Actual := _Counter.Count;
_Expected := 2;
AssertEqual(anyActual := _Actual, anyExpected := _Expected, sMessage := 'two parts are counted');
Succeed();

METHOD PUBLIC CleanUp : BOOL
CleanUp := TRUE;

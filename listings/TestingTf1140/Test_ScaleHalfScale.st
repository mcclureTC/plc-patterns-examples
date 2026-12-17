(*
    ABOUT THIS BLOCK
    From the page "Your first tests, part by part", section "Test 1: a
    function".
    https://mccluretc.github.io/Testing/first-tests/

    The test checks that half of full scale is 50 %:

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
{ attribute 'Name'     := 'Half of full scale is 50 %' }
{ attribute 'Category' := 'Basics/Scaling' }
FUNCTION_BLOCK Test_ScaleHalfScale EXTENDS FB_TestCaseBase
VAR
    _Raw     : INT;
    _Percent : REAL;
END_VAR

// Arrange
_Raw := 13824;
// Act
_Percent := ScaleToPercent(Raw := _Raw, RawFullScale := 27648);
// Assert
AssertAbsEqual(fActual := _Percent, fExpected := 50.0,
               fTolerance := 0.001, sMessage := 'half is 50 %');
Succeed();

METHOD PUBLIC CleanUp : BOOL
CleanUp := TRUE;

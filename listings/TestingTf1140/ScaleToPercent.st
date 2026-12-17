(*
    ABOUT THIS FUNCTION
    From the page "Your first tests, part by part", section "Test 1: a
    function".
    https://mccluretc.github.io/Testing/first-tests/

    A function is the easiest thing to test. It has no memory: the same inputs
    always give the same result. The test only has to call it once and check
    what it returns.

    This one scales a raw analog value to a percentage of the value that means
    full scale. What full scale is depends on the terminal; the test uses
    27648:

    Used here by: Test_ScaleHalfScale.
*)
FUNCTION ScaleToPercent : REAL
VAR_INPUT
    Raw          : INT;
    RawFullScale : INT;      // the raw value at 100 %
END_VAR
(*
    ScaleToPercent

    Raw as a percentage of RawFullScale, limited to 0..100 %.
    A full scale of zero or less gives 0 %.
*)

IF RawFullScale <= 0 THEN
    ScaleToPercent := 0.0;
    RETURN;
END_IF
ScaleToPercent := LIMIT(0.0, INT_TO_REAL(Raw) / INT_TO_REAL(RawFullScale) * 100.0, 100.0);

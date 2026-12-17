(*
    ABOUT THIS BLOCK
    From the page "Why 100 lines to turn on a light?", section "The object
    version".
    https://mccluretc.github.io/GettingStarted/why-100-lines/

    An IoLinkLamp for the IO-Link stack light is a third block implementing
    I_Lamp, with the same blinking, writing to the IO-Link process data
    instead.

    And a test, which runs on a desk in a millisecond, because the lamp is
    given its clock instead of reading the real one (see Testing time):

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
{ attribute 'Name'     := 'A blinking lamp is lit for half a second, then dark for half a second' }
{ attribute 'Category' := 'Lamps' }
FUNCTION_BLOCK Test_LampBlinks EXTENDS FB_TestCaseBase
VAR
    _Output   : BOOL;
    _OpenLoad : BOOL;
    _Clock    : FakeClock;
    _Lamp     : DigitalLamp(Output := _Output, OpenLoad := _OpenLoad, Clock := _Clock);
END_VAR

// Arrange: a lamp that has just been told to blink
_Lamp.Show(Pattern := E_LampPattern.Off);
_Lamp.Show(Pattern := E_LampPattern.Blink);

// Act and assert: one whole blink, without waiting for it
_Lamp.CyclicLogic();
AssertTrue(bCondition := _Output, sMessage := 'a blink starts lit');

_Clock.Advance(Duration := LTIME#500MS);
_Lamp.CyclicLogic();
AssertFalse(bCondition := _Output, sMessage := 'dark after half a second');

_Clock.Advance(Duration := LTIME#500MS);
_Lamp.CyclicLogic();
AssertTrue(bCondition := _Output, sMessage := 'lit again after a second');
Succeed();

METHOD PUBLIC CleanUp : BOOL
CleanUp := TRUE;

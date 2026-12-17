(*
    ABOUT THIS TYPE
    From the page "Why 100 lines to turn on a light?", section "The object
    version".
    https://mccluretc.github.io/GettingStarted/why-100-lines/

    The same requirements, split along the line the procedural version
    blurred: how a lamp works goes into a block, written once; what each lamp
    means stays with the machine.

    - I_Clock and TaskClock, the machine's clock, which MAIN advances once per
      scan: Testing time.
    - FakeClock, the clock a test moves by hand: Testing time.
    - I_Cyclic, the interface for anything with a CyclicLogic() method:
      Composite.
    - FB_TestCaseBase and the assertions, from TF1140: Intro to unit testing.

    What a lamp can be asked to show:

    Used here by: DigitalLamp, I_Lamp, MAIN, NoLamp, Test_LampBlinks.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_LampPattern :
(
    Off   := 0,
    On    := 1,
    Blink := 2
);
END_TYPE

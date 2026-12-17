(*
    NOT COMPILED. This file is text, kept for comparison.
    Another version of MAIN, from the page "Your first tests, part by part",
    section "Registering the tests". The project compiles a different version
    of the same name, and a PLC project can hold only one.

    The test project's MAIN declares one instance of each test case, and calls
    F_CallTestController() every cycle:
*)

PROGRAM MAIN
VAR
    ScaleHalfScale       : Test_ScaleHalfScale;
    ClassicCounterCounts : Test_ClassicCounterCountsParts;
    CounterCounts        : Test_CounterCountsParts;
END_VAR

Tc3_PlcTestFramework.F_CallTestController();

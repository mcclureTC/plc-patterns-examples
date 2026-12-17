(*
    ABOUT THIS PROGRAM
    From the page "OOP vocabulary", section "Interfaces / Interface
    variables".
    https://mccluretc.github.io/GettingStarted/toolkit/

    What this example shows: The object-oriented vocabulary of IEC 61131-3
    Structured Text: function blocks as classes, methods, properties, access
    specifiers, inheritance, ABSTRACT and FINAL, interfaces, references and
    pointers, with C# equivalents.

    An interface variable holds any instance that implements the interface.
    Code that calls through it doesn't know, or care, which block is behind
    it. That one idea is behind almost every principle and pattern on this
    site.
*)
PROGRAM MachineMain
VAR
    RealConveyor : BeltConveyor(RunOutput := GVL_Io.ConveyorRun,          // implements I_Conveyor
                                RunningFeedback := GVL_Io.ConveyorRunning);
    TestConveyor : FakeConveyor;                                          // also implements I_Conveyor
    Conveyor     : I_Conveyor;
END_VAR

Conveyor := RealConveyor;      // on the machine
// Conveyor := TestConveyor;   // in a test or simulation

IF Conveyor <> 0 THEN          // an unassigned interface is 0: never call it
    Conveyor.Start();
END_IF

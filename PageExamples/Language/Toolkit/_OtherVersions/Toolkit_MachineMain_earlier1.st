(*
    NOT COMPILED. This file is text, kept for comparison.
    Another version of MachineMain, from the page "OOP vocabulary", section
    "Building blocks / Instance: the object". The project compiles a different
    version of the same name, and a PLC project can hold only one.

    An instance (or object) is one concrete copy of the class, with its own
    data. In C# you create it at runtime with new. In Structured Text you
    declare it, and the runtime creates it before the first scan:
*)

PROGRAM MachineMain
VAR
    TankValve  : SolenoidValve(Output := GVL_Io.TankValveCoil,
                               OpenFeedback := GVL_Io.TankValveOpen);
    DrainValve : SolenoidValve(Output := GVL_Io.DrainValveCoil,
                               OpenFeedback := GVL_Io.DrainValveOpen);
END_VAR

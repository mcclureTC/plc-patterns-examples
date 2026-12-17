(*
    NOT COMPILED. This file is text, kept for comparison.
    Another version of FillSequence, from the page "D: Dependency Inversion",
    section "The usual version". The project compiles a different version of
    the same name, and a PLC project can hold only one.

    Even after the earlier pages, a common next step looks like this:
*)

FUNCTION_BLOCK FillSequence
VAR
    _TankLevel   : AnalogLevelSensor;   // the sequence owns its hardware
    _TankValve   : SolenoidValve;
    _LevelRaw    AT %I* : INT;          // and its I/O
    _ValveOutput AT %Q* : BOOL;  
END_VAR

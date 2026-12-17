(*
    ABOUT THIS BLOCK
    From the page "S: Single Responsibility", section "Applying it".
    https://mccluretc.github.io/SOLID/single-responsibility/

    Split along the lines of who asks for changes. Each piece gets a name that
    describes its job without the word "and". Each follows the best practices:
    I/O arrives as references through FB_init, commands are methods, results
    are properties, and cyclic work happens in CyclicLogic().

    Used here by: FillStationMain.
*)
FUNCTION_BLOCK FillLogger
VAR
    _Log       : ARRAY[0..99] OF REAL;
    _NextIndex : INT;
END_VAR
(*
    FillLogger (quality)

    Keeps the final level of the last 100 fills. Nothing else.
*)

METHOD PUBLIC Record
VAR_INPUT
    FinalLevel : REAL;
END_VAR
_Log[_NextIndex] := FinalLevel;
_NextIndex := (_NextIndex + 1) MOD 100;

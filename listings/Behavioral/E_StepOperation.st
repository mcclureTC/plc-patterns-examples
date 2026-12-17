(*
    ABOUT THIS TYPE
    From the page "Interpreter", section "What to use instead: steps as data".
    https://mccluretc.github.io/DesignPatterns/patterns/interpreter/

    Do the parsing where text is easy (the HMI, a PC tool, an engineering
    script) and give the PLC structured steps: an operation from an
    enumeration, and its parameters.

    Used here by: ST_RecipeStep.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_StepOperation :
(
    Undefined := 0,
    Fill      := 1,     // Value: target level, percent
    Mix       := 2,     // Duration: how long
    Drain     := 3,
    Wait      := 4      // Duration: how long
);
END_TYPE

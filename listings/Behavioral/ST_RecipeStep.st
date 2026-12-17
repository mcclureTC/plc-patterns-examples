(*
    ABOUT THIS TYPE
    From the page "Interpreter", section "What to use instead: steps as data".
    https://mccluretc.github.io/DesignPatterns/patterns/interpreter/

    Do the parsing where text is easy (the HMI, a PC tool, an engineering
    script) and give the PLC structured steps: an operation from an
    enumeration, and its parameters.

    Nothing else in this project uses it.
*)
TYPE ST_RecipeStep :
STRUCT
    Operation : E_StepOperation;
    Value     : REAL;
    Duration  : TIME;
END_STRUCT
END_TYPE

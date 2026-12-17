(*
    ABOUT THIS TYPE
    From the page "Best practices", section "Function block structure / 4.
    Methods and functions return one value, never VAR_OUTPUT".
    https://mccluretc.github.io/GettingStarted/best-practices/

    Both calls look reasonable, and the compiler accepts both. Only one is
    right. This guideline removes the choice: a method or function you write
    returns exactly one value. If it needs to return two things, it returns a
    structure.

    Used here by: ParseLevel.
*)
TYPE ST_ParsedLevel :
STRUCT
    Value     : REAL;
    IsNumeric : BOOL;
END_STRUCT
END_TYPE

(*
    ABOUT THIS TYPE
    From the page "Stacks", section "Structured Text".
    https://mccluretc.github.io/Collections/stacks/

    The return-step stack holds the steps of one sequence's enumeration:

    Used here by: ReturnStack, ReturnStackReturnsInReverseOrderTest.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_CleanStep :
(
    Undefined   := 0,
    RinseTank   := 10,
    RinseLines  := 20,
    DrainTank   := 30,
    FlushStart  := 100,
    FlushDone   := 190,
    Done        := 500,
    Error       := 900
);
END_TYPE

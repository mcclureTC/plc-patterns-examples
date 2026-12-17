(*
    ABOUT THIS TYPE
    From the page "Equipment modules", section "Structured Text / 4. The
    machine module".
    https://mccluretc.github.io/DesignPatterns/patterns/equipment-modules/

    The machine's whole job is its state machine, in BeforeChildren(), so its
    commands reach the stations in the same scan. It's deliberately the
    simplest one that works: an enumeration and one CASE.

    Used here by: LineModule, LineRunsStopsAndFaultsTest.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_LineState :
(
    Stopped      := 0,
    Filling      := 10,
    Transferring := 20,
    Faulted      := 900
);
END_TYPE

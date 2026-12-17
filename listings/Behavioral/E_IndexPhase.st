(*
    ABOUT THIS TYPE
    From the page "Mediator", section "Structured Text / 2. The mediator".
    https://mccluretc.github.io/DesignPatterns/patterns/mediator/

    Used here by: IndexCoordinator.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_IndexPhase :
(
    Undefined := 0,
    Working   := 1,
    Indexing  := 2
);
END_TYPE

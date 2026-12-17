(*
    ABOUT THIS TYPE
    From the page "Mediator", section "Structured Text / 3. A colleague".
    https://mccluretc.github.io/DesignPatterns/patterns/mediator/

    Any station whose work is one press and lift fits one block, given its own
    actuator and the mediator:

    Used here by: PressStation.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_PressStep :
(
    Idle     := 0,
    Pressing := 1,
    Lifting  := 2
);
END_TYPE

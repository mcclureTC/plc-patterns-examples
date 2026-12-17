(*
    ABOUT THIS TYPE
    From the page "Supporting code", section "Commands and sequences /
    PickAndPlaceSequence".
    https://mccluretc.github.io/GettingStarted/supporting-code/

    The sequence in the Template Method page's wiring. Every move step is the
    same three lines: command the move, go on when it's confirmed, fail with
    the actuator's own name and text if it faults. ExtendThen() and
    RetractThen() hold those lines once, so each step in the CASE reads as
    what it does.

    Used here by: PickAndPlaceSequence.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_PickStep :
(
    Undefined     := 0,
    Idle          := 10,
    LowerToPick   := 20,
    Grip          := 30,
    RaiseWithPart := 40,
    SlideOut      := 50,
    LowerToPlace  := 60,
    OpenGripper   := 70,
    RaiseEmpty    := 80,
    SlideIn       := 90,
    Done          := 100,
    Error         := 900
);
END_TYPE

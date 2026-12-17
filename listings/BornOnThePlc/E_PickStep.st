(*
    ABOUT THIS TYPE
    From the page "Supporting code", section "Commands and sequences /
    PickAndPlaceSequence".
    https://mccluretc.github.io/GettingStarted/supporting-code/
    This copy is the complete version, from the BottleFiller machine example.

    The sequence in the Template Method page's wiring. Every move step is the
    same three lines: command the move, go on when it's confirmed, fail with
    the actuator's own name and text if it faults. ExtendThen() and
    RetractThen() hold those lines once, so each step in the CASE reads as
    what it does.

    Used here by: PickAndPlaceModule, PickAndPlaceSequence.
*)
(*
    E_PickStep

    The steps of PickAndPlaceSequence, in the order they run. Steps are
    numbered in tens so one can be added between two others without
    renumbering: ClampPart (65) and ReleaseFixture (85) sit in such gaps. Zero
    is Undefined, so a variable that was never set isn't mistaken for a real
    step.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_PickStep :
(
    Undefined      := 0,
    Idle           := 10,
    LowerToPick    := 20,
    Grip           := 30,
    RaiseWithPart  := 40,
    SlideOut       := 50,
    LowerToPlace   := 60,
    ClampPart      := 65,
    OpenGripper    := 70,
    RaiseEmpty     := 80,
    ReleaseFixture := 85,
    SlideIn        := 90,
    Done           := 100,
    Error          := 900
);
END_TYPE

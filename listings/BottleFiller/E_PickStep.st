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

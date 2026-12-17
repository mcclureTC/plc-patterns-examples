(*
    ABOUT THIS TYPE
    From the page "Supporting code", section "Commands and sequences /
    ClampedPickAndPlaceSequence".
    https://mccluretc.github.io/GettingStarted/supporting-code/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The Null Object and Variant management pages add a clamp that holds the
    part in the fixture while the gripper opens and lifts away. On a machine
    without one, the clamp is a NullActuator, and the same steps run. It's
    PickAndPlaceSequence with a fourth actuator and two more steps, ClampPart
    and ReleaseFixture.

    Used here by: ClampedPickAndPlaceSequence.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_ClampedPickStep :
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

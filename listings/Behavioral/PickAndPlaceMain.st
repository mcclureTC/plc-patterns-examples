(*
    ABOUT THIS PROGRAM
    From the page "Template Method", section "Structured Text / 4. Wiring it
    up".
    https://mccluretc.github.io/DesignPatterns/patterns/template-method/

    What this example shows: Write the steps every variant shares once, in a
    base function block, and leave named gaps for the steps that differ. Each
    variant fills in the gaps; none of them can change the order.

    The pick-and-place sequence receives the three as I_Actuator through its
    own FB_init, as on the Dependency Inversion page. It calls Extend() and
    waits for IsExtended, and never knows which kind of actuator it is moving:
    a single-solenoid lift, a double-solenoid slide and a gripper with a
    settle time all look the same to it.

    The sequence is listed on the Supporting code page.
*)
PROGRAM PickAndPlaceMain
VAR
    LiftCylinder  : SingleSolenoidCylinder(Name := 'Lift', MoveTimeout := T#1S,
                                           Solenoid := GVL_Io.LiftValve,
                                           ExtendedSensor := GVL_Io.LiftDown,
                                           RetractedSensor := GVL_Io.LiftUp);
    SlideCylinder : DoubleSolenoidCylinder(Name := 'Slide', MoveTimeout := T#2S,
                                           ExtendCoil := GVL_Io.SlideOutCoil,
                                           RetractCoil := GVL_Io.SlideInCoil,
                                           ExtendedSensor := GVL_Io.SlideOut,
                                           RetractedSensor := GVL_Io.SlideIn);
    PartGripper   : Gripper(Name := 'Gripper', MoveTimeout := T#500MS,
                            Solenoid := GVL_Io.GripperValve,
                            ExtendedSensor := GVL_Io.GripperClosed,
                            RetractedSensor := GVL_Io.GripperOpen);
    PickPlace     : PickAndPlaceSequence(Lift := LiftCylinder, Slide := SlideCylinder,
                                         Gripper := PartGripper);
END_VAR

PickPlace.CyclicLogic();          // decides what to move
LiftCylinder.CyclicLogic();       // then each actuator moves and supervises itself
SlideCylinder.CyclicLogic();
PartGripper.CyclicLogic();

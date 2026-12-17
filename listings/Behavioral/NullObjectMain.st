(*
    ABOUT THIS PROGRAM
    From the page "Null Object", section "Structured Text / 3. Choosing per
    machine".
    https://mccluretc.github.io/DesignPatterns/patterns/null-object/

    What this example shows: When a piece of equipment isn't fitted, give the
    code that uses it a stand-in that does nothing, safely, instead of asking
    "is it there?" everywhere it's used.

    If each machine variant has its own project, or its own main program, the
    choice is one declaration. On variant A:
*)
PROGRAM NullObjectMain                    // variant A: no hold-down clamp
VAR
    Lift        : SingleSolenoidCylinder(Name := 'Lift', MoveTimeout := T#1S,
                                         Solenoid := GVL_Io.LiftValve,
                                         ExtendedSensor := GVL_Io.LiftDown,
                                         RetractedSensor := GVL_Io.LiftUp);
    Slide       : DoubleSolenoidCylinder(Name := 'Slide', MoveTimeout := T#2S,
                                         ExtendCoil := GVL_Io.SlideOutCoil,
                                         RetractCoil := GVL_Io.SlideInCoil,
                                         ExtendedSensor := GVL_Io.SlideOut,
                                         RetractedSensor := GVL_Io.SlideIn);
    PartGripper : Gripper(Name := 'Gripper', MoveTimeout := T#500MS,
                          Solenoid := GVL_Io.GripperValve,
                          ExtendedSensor := GVL_Io.GripperClosed,
                          RetractedSensor := GVL_Io.GripperOpen);
    Clamp       : NullActuator(Name := 'Clamp (not fitted)');
    PickPlace   : ClampedPickAndPlaceSequence(Lift := Lift, Slide := Slide, Gripper := PartGripper,
                                              Clamp := Clamp);
END_VAR

Lift.CyclicLogic();
Slide.CyclicLogic();
PartGripper.CyclicLogic();
PickPlace.CyclicLogic();

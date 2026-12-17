(*
    NOT COMPILED. This file is text, kept for comparison.
    Another version of NullObjectMain, from the page "Null Object", section
    "Structured Text / 4. One program for both variants". The project compiles
    a different version of the same name, and a PLC project can hold only one.
*)

PROGRAM NullObjectMain                    // both variants
VAR
    // ... Lift, Slide and PartGripper as before
    RealClamp : SingleSolenoidCylinder(Name := 'Clamp', MoveTimeout := T#1S,
                                       Solenoid := GVL_Io.ClampValve,
                                       ExtendedSensor := GVL_Io.ClampClosed,
                                       RetractedSensor := GVL_Io.ClampOpen);
    NoClamp   : NullActuator(Name := 'Clamp (not fitted)');
    Clamp     : ActuatorSelector(Fitted := RealClamp, NotFitted := NoClamp,
                                 IsFitted := GVL_Site.HasHoldDownClamp);
    PickPlace : ClampedPickAndPlaceSequence(Lift := Lift, Slide := Slide, Gripper := PartGripper,
                                            Clamp := Clamp);
END_VAR

Lift.CyclicLogic();
Slide.CyclicLogic();
PartGripper.CyclicLogic();
IF Clamp.IsFitted THEN                 // the choice was made once; read it from the selector
    RealClamp.CyclicLogic();
END_IF
PickPlace.CyclicLogic();

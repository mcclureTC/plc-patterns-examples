(*
    ABOUT THIS PROGRAM
    From the page "Composite", section "When the tree also runs the machine /
    A group that runs its children".
    https://mccluretc.github.io/DesignPatterns/patterns/composite/

    What this example shows: Treat a group of blocks the same way as a single
    block. The group implements the same interface as its members, and answers
    by asking them, so a group can hold devices, other groups, or both.

    The order is the design. A parent that runs its children has to choose
    when its own logic runs:

    - Before the children: This scan; Last scan's
    - After the children: Next scan; This scan's
    - Split: decide before, evaluate after: This scan; This scan's

    ModuleGroup builds in the split: BeforeChildren() decides, the children
    run, and AfterChildren() evaluates. A station that needs only one of them
    overrides only that one. CyclicLogic() is FINAL so no station can skip
    running its children. That's a choice, as on the Template Method page.

    The composition root now declares everything, builds the tree once, and
    makes one cyclic call:
*)
PROGRAM MAIN
VAR
    TankValve    : SolenoidValve(Output := GVL_Io.TankValveCoil,
                                 OpenFeedback := GVL_Io.TankValveOpen,
                                 FaultDelay := T#2S);
    DrainValve   : SolenoidValve(Output := GVL_Io.DrainValveCoil,
                                 OpenFeedback := GVL_Io.DrainValveOpen,
                                 FaultDelay := T#2S);
    LiftCylinder : SingleSolenoidCylinder(Name := 'Lift', MoveTimeout := T#1S,
                                          Solenoid := GVL_Io.LiftValve,
                                          ExtendedSensor := GVL_Io.LiftDown,
                                          RetractedSensor := GVL_Io.LiftUp);
    PartGripper  : Gripper(Name := 'Gripper', MoveTimeout := T#500MS,
                           Solenoid := GVL_Io.GripperValve,
                           ExtendedSensor := GVL_Io.GripperClosed,
                           RetractedSensor := GVL_Io.GripperOpen);

    Filling      : ModuleGroup(Name := 'Filling');
    PickAndPlace : ModuleGroup(Name := 'Pick and place');
    Machine      : ModuleGroup(Name := 'Line 1');

    Wired        : BOOL;
    WiredOk      : BOOL;
END_VAR

IF NOT Wired THEN
    Wired := TRUE;
    TankValve.Name := 'Tank valve';       // shown in the fault text
    DrainValve.Name := 'Drain valve';
    WiredOk := Filling.AddChild(Child := TankValve);
    WiredOk := Filling.AddChild(Child := DrainValve) AND WiredOk;
    WiredOk := PickAndPlace.AddChild(Child := LiftCylinder) AND WiredOk;
    WiredOk := PickAndPlace.AddChild(Child := PartGripper) AND WiredOk;
    WiredOk := Machine.AddChild(Child := Filling) AND WiredOk;
    WiredOk := Machine.AddChild(Child := PickAndPlace) AND WiredOk;
END_IF

Machine.CyclicLogic();                // runs the stations, which run their devices

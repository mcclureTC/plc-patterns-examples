(*
    ABOUT THIS PROGRAM
    From the page "Composite", section "Structured Text / 3. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/composite/

    What this example shows: Treat a group of blocks the same way as a single
    block. The group implements the same interface as its members, and answers
    by asking them, so a group can hold devices, other groups, or both.

    The groups have no CyclicLogic(): they hold no state between scans, and
    answer from their children whenever they're asked. They're asked after the
    devices' CyclicLogic(), so the answers are this scan's.

    The tree is built once, on the first scan, and every AddChild() result is
    collected in WiredOk. A FALSE there means a list was full or a child was
    added twice: show it on the HMI rather than run with a device nobody is
    watching.
*)
PROGRAM CompositeMain
VAR
    TankValve     : SolenoidValve(Output := GVL_Io.TankValveCoil,
                                  OpenFeedback := GVL_Io.TankValveOpen,
                                  FaultDelay := T#2S);
    DrainValve    : SolenoidValve(Output := GVL_Io.DrainValveCoil,
                                  OpenFeedback := GVL_Io.DrainValveOpen,
                                  FaultDelay := T#2S);
    LiftCylinder  : SingleSolenoidCylinder(Name := 'Lift', MoveTimeout := T#1S,
                                           Solenoid := GVL_Io.LiftValve,
                                           ExtendedSensor := GVL_Io.LiftDown,
                                           RetractedSensor := GVL_Io.LiftUp);
    PartGripper   : Gripper(Name := 'Gripper', MoveTimeout := T#500MS,
                            Solenoid := GVL_Io.GripperValve,
                            ExtendedSensor := GVL_Io.GripperClosed,
                            RetractedSensor := GVL_Io.GripperOpen);

    Filling       : EquipmentGroup(Name := 'Filling');
    PickAndPlace  : EquipmentGroup(Name := 'Pick and place');
    Machine       : EquipmentGroup(Name := 'Line 1');

    ResetEdge     : R_TRIG;
    Wired         : BOOL;
    WiredOk       : BOOL;
END_VAR

// Build the tree once, from the devices up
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

TankValve.CyclicLogic();
DrainValve.CyclicLogic();
LiftCylinder.CyclicLogic();
PartGripper.CyclicLogic();

// The HMI asks any level the same way
GVL_Hmi.MachineFaulted := Machine.HasFault;
GVL_Hmi.MachineFaultText := Machine.FaultText;
GVL_Hmi.FillingFaulted := Filling.HasFault;
GVL_Hmi.PickAndPlaceFaulted := PickAndPlace.HasFault;

ResetEdge(CLK := GVL_Hmi.ResetPressed);
IF ResetEdge.Q THEN
    Machine.Reset();                  // reaches every device on the line
END_IF

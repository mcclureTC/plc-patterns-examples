(*
    ABOUT THIS PROGRAM
    From the page "Equipment modules", section "Structured Text / 5. Wiring it
    up".
    https://mccluretc.github.io/DesignPatterns/patterns/equipment-modules/

    What this example shows: Give each station a block that runs its own
    sequence and then its devices, and put one machine module above the
    stations that decides which of them works now. The machine module only
    ever asks a station to do one cycle, and whether that cycle is done.

    The composition root declares the devices, the operations and the modules,
    and builds the tree once:
*)
PROGRAM LineMain
VAR
    Clock        : TaskClock(CycleTime := LTIME#10MS);
    // TankValve, DrainValve, TankLevel, LiftCylinder, SlideCylinder and PartGripper
    // as on the pages they come from

    TankFill     : FillSequence(LevelSensor := TankLevel, FillValve := TankValve);
    Dose         : DrainTankCommand(DrainValve := DrainValve, Level := TankLevel,
                                    Clock := Clock, Timeout := LTIME#30S);
    PickPlace    : PickAndPlaceSequence(Lift := LiftCylinder, Slide := SlideCylinder,
                                        Gripper := PartGripper);

    Filling      : FillingModule(Name := 'Filling', Fill := TankFill, Dose := Dose);
    PickAndPlace : PickAndPlaceModule(Name := 'Pick and place', Sequence := PickPlace);
    Line         : LineModule(Name := 'Line 1', Filler := Filling, Transfer := PickAndPlace);

    Wired        : BOOL;
    WiredOk      : BOOL;
END_VAR

IF NOT Wired THEN
    Wired := TRUE;
    WiredOk := Filling.AddChild(Child := TankValve);
    WiredOk := Filling.AddChild(Child := DrainValve) AND WiredOk;
    WiredOk := PickAndPlace.AddChild(Child := LiftCylinder) AND WiredOk;
    WiredOk := PickAndPlace.AddChild(Child := SlideCylinder) AND WiredOk;
    WiredOk := PickAndPlace.AddChild(Child := PartGripper) AND WiredOk;
    WiredOk := Line.AddChild(Child := Filling) AND WiredOk;
    WiredOk := Line.AddChild(Child := PickAndPlace) AND WiredOk;
END_IF

Clock.CyclicLogic();
Line.CyclicLogic();                             // the line, then each station, then its devices

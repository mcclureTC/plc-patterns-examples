(*
    ABOUT THIS PROGRAM
    From the page "Mediator", section "Structured Text / 4. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/mediator/

    What this example shows: Let a group of blocks cooperate without knowing
    about each other. Each one talks only to a mediator, and the mediator
    holds the rules for how they work together.

    IndexTableDrive is the real I_Indexer: a motor contactor and an in-
    position sensor. It's listed on the Supporting code page.

    The coordinator and the stations need each other: each station gets the
    coordinator through FB_init, and the coordinator gets the stations through
    AddStation(), once, on the first scan. Neither could be built first if
    both used FB_init.
*)
PROGRAM IndexTableMain
VAR
    Table       : IndexTableDrive(Motor := GVL_Io.TableMotor,
                                  InPosition := GVL_Io.TableInPosition);
    Coordinator : IndexCoordinator(Indexer := Table);

    CapHead     : SingleSolenoidCylinder(Name := 'Cap head', MoveTimeout := T#1S,
                                         Solenoid := GVL_Io.CapHeadValve,
                                         ExtendedSensor := GVL_Io.CapHeadDown,
                                         RetractedSensor := GVL_Io.CapHeadUp);
    StampHead   : SingleSolenoidCylinder(Name := 'Stamp', MoveTimeout := T#500MS,
                                         Solenoid := GVL_Io.StampValve,
                                         ExtendedSensor := GVL_Io.StampDown,
                                         RetractedSensor := GVL_Io.StampUp);
    Capper      : PressStation(Name := 'Capper', Coordinator := Coordinator, Head := CapHead);
    DateStamp   : PressStation(Name := 'Date stamp', Coordinator := Coordinator, Head := StampHead);

    Wired       : BOOL;
    WiredOk     : BOOL;
END_VAR

IF NOT Wired THEN
    Wired := TRUE;
    WiredOk := Coordinator.AddStation(Station := Capper);
    WiredOk := Coordinator.AddStation(Station := DateStamp) AND WiredOk;
END_IF

Coordinator.CyclicLogic();             // decide: may the stations work, or may the table turn?
Capper.CyclicLogic();                  // the stations act on this scan's decision
DateStamp.CyclicLogic();
CapHead.CyclicLogic();
StampHead.CyclicLogic();
Table.CyclicLogic();

GVL_Hmi.TableWaitingFor := Coordinator.WaitingFor;

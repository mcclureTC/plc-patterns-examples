(*
    ABOUT THIS PROGRAM
    From the page "Observer", section "Structured Text / 4. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/observer/

    What this example shows: Let one block announce that something happened,
    and let any number of other blocks react, without the announcer knowing
    who they are. Listeners subscribe; the subject tells every subscriber, the
    moment it happens.

    Subscription and watching happen once, on the first scan, before the
    watcher's first CyclicLogic(), and every return value is collected in
    WiredOk. A FALSE there means a list was full or a listener was subscribed
    twice: show it on the HMI rather than run with a stack light nobody told
    about alarms.
*)
PROGRAM ObserverMain
VAR
    Clock       : TaskClock(CycleTime := LTIME#10MS);
    TankValve   : SolenoidValve(Output := GVL_Io.TankValveCoil,
                                OpenFeedback := GVL_Io.TankValveOpen,
                                FaultDelay := T#2S);
    DrainValve  : SolenoidValve(Output := GVL_Io.DrainValveCoil,
                                OpenFeedback := GVL_Io.DrainValveOpen,
                                FaultDelay := T#2S);

    Alarms      : AlarmWatcher(Clock := Clock);
    Lamp        : StackLight(Red := GVL_Io.StackLightRed, Amber := GVL_Io.StackLightAmber);
    History     : AlarmHistory;

    Wired       : BOOL;
    WiredOk     : BOOL;
END_VAR

IF NOT Wired THEN
    Wired := TRUE;
    WiredOk := Alarms.Subscribe(Listener := Lamp);
    WiredOk := Alarms.Subscribe(Listener := History) AND WiredOk;
    WiredOk := Alarms.Watch(Device := TankValve, Severity := E_Severity.Error) AND WiredOk;
    WiredOk := Alarms.Watch(Device := DrainValve, Severity := E_Severity.Warning) AND WiredOk;
END_IF

Clock.CyclicLogic();
TankValve.CyclicLogic();
DrainValve.CyclicLogic();
Alarms.CyclicLogic();                 // after the devices: it reads what they reported this scan

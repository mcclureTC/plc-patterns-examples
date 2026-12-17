(*
    ABOUT THIS PROGRAM
    From the page "Adapter", section "Structured Text / 5. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/adapter/

    What this example shows: Wrap a device or library that doesn't fit your
    interface in a small function block that does, so the rest of the program
    speaks one language and only the wrapper speaks the vendor's.

    The composition root is the only place that knows which drive this machine
    has:
*)
PROGRAM AdapterMain
VAR
    PumpDrive : Cia402DriveAdapter(Name := 'Feed pump drive', MaxSpeedRpm := 1500.0,
                                   ControlWord := GVL_Io.PumpControlWord,
                                   StatusWord := GVL_Io.PumpStatusWord,
                                   TargetVelocity := GVL_Io.PumpTargetVelocity,
                                   ActualVelocity := GVL_Io.PumpActualVelocity);
    FeedPump  : FeedPumpControl(Drive := PumpDrive);
END_VAR

FeedPump.SetDemand(Demand := GVL_Process.PumpDemand);
FeedPump.CyclicLogic();                        // decide
PumpDrive.CyclicLogic();                       // translate, and write to the drive

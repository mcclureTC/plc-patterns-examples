(*
    ABOUT THIS PROGRAM
    From the page "Why 100 lines to turn on a light?", section "The object
    version".
    https://mccluretc.github.io/GettingStarted/why-100-lines/

    What this example shows: It's the first objection to object-oriented PLC
    code, and it's a fair one: a light needs one line. The object version
    isn't 100 lines for turning on a light. It's the price of everything that
    happens to that light over the life of a machine, paid once, instead of on
    every machine.

    That's the "100 lines". On a machine, it's used like this:
*)
PROGRAM MAIN
VAR
    Clock     : TaskClock(CycleTime := LTIME#10MS);    // the task's cycle time
    GreenLamp : DigitalLamp(Output := GVL_Io.GreenLamp, OpenLoad := GVL_Io.GreenLampOpenLoad, Clock := Clock);
    // On a machine without a stack light:  GreenLamp : NoLamp;
    Green     : E_LampPattern;
END_VAR

Clock.CyclicLogic();

// What the green lamp means on this machine
IF GVL_Hmi.LampTest THEN
    Green := E_LampPattern.On;
ELSIF Machine.IsFaulted THEN
    Green := E_LampPattern.Blink;
ELSIF Machine.IsRunning THEN
    Green := E_LampPattern.On;
ELSE
    Green := E_LampPattern.Off;
END_IF
GreenLamp.Show(Pattern := Green);
GreenLamp.CyclicLogic();
GVL_Hmi.GreenLampBroken := GreenLamp.IsBroken;

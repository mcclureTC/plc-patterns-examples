(*
    ABOUT THIS PROGRAM
    From the page "I: Interface Segregation", section "Applying it".
    https://mccluretc.github.io/SOLID/interface-segregation/

    What this example shows: The Interface Segregation Principle for IEC
    61131-3: small role interfaces for devices, HMI faceplates, alarms and
    maintenance.

    I_Diagnosable already extends __SYSTEM.IQueryInterface, so I_FillValve
    still does too.

    Now the callers get much simpler. The alarm list doesn't care whether a
    device is a pump or a valve:
*)
PROGRAM AlarmSummary
VAR
    Devices    : ARRAY[0..2] OF I_Diagnosable;
    FaultCount : INT;
    i          : INT;
END_VAR

FaultCount := 0;
FOR i := 0 TO 2 DO
    IF Devices[i] <> 0 AND_THEN Devices[i].HasFault THEN
        FaultCount := FaultCount + 1;
    END_IF
END_FOR

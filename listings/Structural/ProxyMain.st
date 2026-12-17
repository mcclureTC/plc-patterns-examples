(*
    ABOUT THIS PROGRAM
    From the page "Proxy", section "Structured Text / 4. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/proxy/

    What this example shows: Put a block with the same interface in front of a
    device, and let it decide whether, when, or to which device each call
    goes. The caller can't tell it isn't talking to the device itself.

    ManualValvePanel handles the HMI's open and close buttons; all it needs is
    an I_FillValve, and it never sees the real valve. It's listed on the
    Supporting code page. The real TankValve is named in only one other place:
    the mode-change line, which belongs to the composition root because only
    the composition root knows the two callers share one valve.
*)
PROGRAM ProxyMain
VAR
    TankLevel     : FieldbusLevelSensor(FieldbusLevel := GVL_Io.TankLevel,
                                        IsCommunicationOk := GVL_Io.TankSensorOk,
                                        TankHeight := 2000.0);
    TankValve     : SolenoidValve(Output := GVL_Io.TankValveCoil,
                                  OpenFeedback := GVL_Io.TankValveOpen,
                                  FaultDelay := T#2S);

    // One authority, one proxy per caller
    Mode          : ModeAuthority;
    SequenceValve : GuardedValve(Valve := TankValve, Authority := Mode,
                                 Source := E_CommandSource.Sequence);
    ManualValve   : GuardedValve(Valve := TankValve, Authority := Mode,
                                 Source := E_CommandSource.Manual);

    TankFill      : FillSequence(LevelSensor := TankLevel, FillValve := SequenceValve);
    ManualPanel   : ManualValvePanel(Valve := ManualValve,
                                     OpenPressed := GVL_Hmi.ManualOpenPressed,
                                     ClosePressed := GVL_Hmi.ManualClosePressed);
    WasManual     : BOOL;
END_VAR

Mode.IsManualMode := GVL_Hmi.IsManualMode;

// A change of owner leaves the valve closed
IF Mode.IsManualMode <> WasManual THEN
    TankValve.Close();
END_IF
WasManual := Mode.IsManualMode;

ManualPanel.CyclicLogic();
TankFill.CyclicLogic();
TankValve.CyclicLogic();

(*
    ABOUT THIS PROGRAM
    From the page "Facade", section "Structured Text / 5. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/facade/

    What this example shows: Put one simple interface in front of a group of
    blocks that are usually used together. Callers get the common cases in one
    place; the blocks behind it stay unchanged and can still be used directly.

    The startup check is now one line per terminal, and the diagnostics screen
    shows Slave14.Name, TO_STRING(Slave14.Condition) and Slave14.FaultText.
    When the machine has forty terminals, the line of ANDs becomes a loop over
    an array of I_SlaveStatus, or a Composite that rolls terminals up into
    stations.

    CoeVerification and its SDO access are built on the Execute / Busy / Done
    / Error page, and AnalogInputChannel on the Bridge page. The facade only
    needs their interfaces, which is exactly the point.
*)
PROGRAM FacadeMain
VAR
    // Slave 14: two analog inputs (tank level, line pressure)
    Slave14Health  : EtherCatSlaveHealth(Name := 'Slave 14 (analog in)',
                                         WcState := GVL_Io.Slave14.WcState,
                                         InfoState := GVL_Io.Slave14.InfoState);
    Slave14Sdo     : EcCoeSdoAccess(NetId := GVL_Site.EtherCatMasterNetId, SlaveAddr := 1014);
    Slave14Config  : CoeVerification(Name := 'Slave 14 parameters', Sdo := Slave14Sdo,
                                     Parameters := GVL_Coe.Slave14Parameters, Count := 4);
    TankLevelIn    : AnalogInputChannel(Name := 'Tank level',
                                        Value := GVL_Io.Slave14.Ch1Value,
                                        Underrange := GVL_Io.Slave14.Ch1Underrange,
                                        Overrange := GVL_Io.Slave14.Ch1Overrange,
                                        Error := GVL_Io.Slave14.Ch1Error,
                                        FullScale := 32767, Health := Slave14Health);
    LinePressureIn : AnalogInputChannel(Name := 'Line pressure',
                                        Value := GVL_Io.Slave14.Ch2Value,
                                        Underrange := GVL_Io.Slave14.Ch2Underrange,
                                        Overrange := GVL_Io.Slave14.Ch2Overrange,
                                        Error := GVL_Io.Slave14.Ch2Error,
                                        FullScale := 32767, Health := Slave14Health);
    Slave14        : SlaveStatus(Name := 'Slave 14 (analog in)',
                                 Health := Slave14Health, Configuration := Slave14Config,
                                 Channel1 := TankLevelIn, Channel2 := LinePressureIn);
    // ... one group per slave
END_VAR

Slave14Config.CyclicLogic();
Slave14.CyclicLogic();                // after its parts

GVL_Hmi.IoReady := Slave14.IsReady;   // AND the IsReady of every other slave
IF GVL_Hmi.ReverifySlave14 THEN
    GVL_Hmi.ReverifySlave14 := FALSE;
    Slave14.Reverify();
END_IF

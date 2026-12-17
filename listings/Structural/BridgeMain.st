(*
    ABOUT THIS PROGRAM
    From the page "Bridge", section "Structured Text / 4. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/bridge/

    What this example shows: Split a block that varies in two directions into
    two families, and join them with one small interface. Each family then
    grows on its own: a new device doesn't need a new signal source, and a new
    signal source doesn't need a new device.

    The FullScale and range values are examples; take the real ones from the
    terminal's and the sensor's documentation. TankValve is declared as on the
    other pages.
*)
PROGRAM BridgeMain
VAR
    // Sources: where the signals come from
    Slave14Health  : EtherCatSlaveHealth(Name := 'Slave 14 (analog in)',
                                         WcState := GVL_Io.Slave14.WcState,
                                         InfoState := GVL_Io.Slave14.InfoState);
    TankLevelIn    : AnalogInputChannel(Name := 'Tank level',
                                        Value := GVL_Io.Slave14.Ch1Value,
                                        Underrange := GVL_Io.Slave14.Ch1Underrange,
                                        Overrange := GVL_Io.Slave14.Ch1Overrange,
                                        Error := GVL_Io.Slave14.Ch1Error,
                                        FullScale := 32767, Health := Slave14Health);
    PressureIn     : IoLinkAnalogInput(Value := GVL_Io.PressureSensor.Value,
                                       IsDeviceOk := GVL_Io.PressureSensor.IsValid,
                                       RangeLow := 0, RangeHigh := 10000);

    // Devices: what the signals mean
    TankLevel      : TankLevelSensor(Input := TankLevelIn, EmptyAt := 0.05, FullAt := 0.92);
    LinePressure   : LinePressureSensor(Input := PressureIn, RangeBar := 10.0);

    // Logic: knows only the device interfaces
    TankFill       : FillSequence(LevelSensor := TankLevel, FillValve := TankValve);
    // ...
END_VAR

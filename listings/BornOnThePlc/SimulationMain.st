(*
    ABOUT THIS PROGRAM
    From the page "Simulation by interface swap", section "Structured Text /
    5. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/simulation-by-interface-swap/

    What this example shows: Run the real machine program with some or all of
    its devices replaced: by a simulation on a desk, by a similar device on a
    bench, or by a scripted double in a test. Every device sits behind an
    interface, and a per-device site setting decides which implementation
    answers.

    Role in the pattern: Composition root. Reads the site setting, and wires
    the chosen source.

    LevelSensorRouter is the same shape as FillValveRouter, for I_LevelSensor,
    listed on the Supporting code page. FillSequence is the block from the
    Dependency Inversion page, unchanged: it was written against interfaces,
    so it never needed to know any of this was possible.

    The tank model reads the routed valves. With the valves simulated and the
    level simulated, the whole station runs on a desk. With the valves real
    and the level simulated, a bench with two real valves and no tank still
    runs a complete fill.
*)
PROGRAM SimulationMain
VAR
    Clock          : TaskClock(CycleTime := LTIME#10MS);

    // Every candidate is declared; the routers choose
    RealTankValve  : SolenoidValve(Output := GVL_Io.TankValveCoil,
                                   OpenFeedback := GVL_Io.TankValveOpen,
                                   FaultDelay := T#2S);
    SimTankValve   : SimulatedValve(Name := 'Tank valve', Clock := Clock, TravelTime := LTIME#400MS);
    TankValve      : FillValveRouter(Name := 'Tank valve', Source := GVL_Site.TankValveSource,
                                     FinalHardware := RealTankValve, SimilarHardware := 0,
                                     Simulation := SimTankValve, Test := 0);

    RealDrainValve : SolenoidValve(Output := GVL_Io.DrainValveCoil,
                                   OpenFeedback := GVL_Io.DrainValveOpen,
                                   FaultDelay := T#2S);
    SimDrainValve  : SimulatedValve(Name := 'Drain valve', Clock := Clock, TravelTime := LTIME#400MS);
    DrainValve     : FillValveRouter(Name := 'Drain valve', Source := GVL_Site.DrainValveSource,
                                     FinalHardware := RealDrainValve, SimilarHardware := 0,
                                     Simulation := SimDrainValve, Test := 0);

    // The simulated tank reads the routed valves, real or simulated
    SimTank        : TankModel(Inflow := TankValve, Outflow := DrainValve, Clock := Clock,
                               FillRate := 5.0, DrainRate := 8.0, StartLevel := 20.0);
    RealLevel      : FieldbusLevelSensor(FieldbusLevel := GVL_Io.TankLevel,
                                         IsCommunicationOk := GVL_Io.TankSensorOk,
                                         TankHeight := 2000.0);
    TankLevel      : LevelSensorRouter(Name := 'Tank level', Source := GVL_Site.TankLevelSource,
                                       FinalHardware := RealLevel, SimilarHardware := 0,
                                       Simulation := SimTank, Test := 0);

    // The logic, unchanged from every other page
    TankFill       : FillSequence(LevelSensor := TankLevel, FillValve := TankValve);
END_VAR

Clock.CyclicLogic();
TankLevel.CyclicLogic();               // runs SimTank only when it's the chosen level source
TankFill.CyclicLogic();
TankValve.CyclicLogic();               // runs the real or the simulated valve, never both
DrainValve.CyclicLogic();

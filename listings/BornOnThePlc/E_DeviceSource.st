(*
    ABOUT THIS TYPE
    From the page "Simulation by interface swap", section "Structured Text /
    1. The site setting".
    https://mccluretc.github.io/DesignPatterns/patterns/simulation-by-interface-swap/

    Used here by: FillValveRouter, GVL_Site, LevelSensorRouter,
    SimulationCheck, SimulationCheckTest.
*)
{attribute 'qualified_only'}
{attribute 'strict'}
{attribute 'to_string'}
TYPE E_DeviceSource :
(
    Undefined       := 0,
    FinalHardware   := 1,
    SimilarHardware := 2,
    Simulation      := 3,
    Test            := 4
);
END_TYPE

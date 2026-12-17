(*
    ABOUT THIS TYPE
    From the page "Simulation by interface swap", section "Structured Text /
    1. The site setting".
    https://mccluretc.github.io/DesignPatterns/patterns/simulation-by-interface-swap/
    This copy is the complete version, from the BottleFiller machine example.

    Used here by: ActuatorRouter, LevelSensorRouter.
*)
(*
    E_DeviceSource

    Which implementation of a device a router forwards to. GVL_Site holds one
    of these for each device, so each site, the office and the test bench
    choose without changing code: the machine's real hardware, a similar
    device on a bench, a simulation, or a test's double. Zero is Undefined, so
    a switch that was never set selects nothing.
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

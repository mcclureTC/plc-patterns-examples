(*
    ABOUT THIS VARIABLE LIST
    From the page "Simulation by interface swap", section "Structured Text /
    1. The site setting".
    https://mccluretc.github.io/DesignPatterns/patterns/simulation-by-interface-swap/

    GVL_Site is the same list the Null Object page uses for fitted options. It
    belongs to the controller, not to the program: the office laptop, the
    bench and each machine have their own. The settings are CONSTANT so
    they're known when FB_init runs, and changing one means a download, which
    is the right amount of ceremony for swapping a real valve for a pretend
    one.

    Undefined is never a choice. A device left at Undefined gets nothing
    wired, and reports it.

    Used here by: SimulationMain, TerminalReadMain.
*)
{attribute 'qualified_only'}    // added for this project: the code uses these names qualified
VAR_GLOBAL CONSTANT                    // GVL_Site: edited per controller, never overwritten by a release
    TankValveSource  : E_DeviceSource := E_DeviceSource.Simulation;
    DrainValveSource : E_DeviceSource := E_DeviceSource.Simulation;
    TankLevelSource  : E_DeviceSource := E_DeviceSource.Simulation;
    ScannerSource    : E_DeviceSource := E_DeviceSource.SimilarHardware;
    IsOnMachine      : BOOL := FALSE;    // TRUE on the real machine: anything not final is a fault
    // Added for this project: used by other pages in the group, not in the page's listing
    EtherCatMasterNetId : STRING(23) := '';
END_VAR

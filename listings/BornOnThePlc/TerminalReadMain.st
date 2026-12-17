(*
    ABOUT THIS PROGRAM
    From the page "Execute / Busy / Done / Error", section "Structured Text /
    4. Wiring it up".
    https://mccluretc.github.io/DesignPatterns/patterns/execute-busy-done-error/

    What this example shows: An operation that takes many scans needs a
    contract: how it starts, how callers know it's still running, and how it
    ends. Exactly one way to start, one state while running, and exactly one
    of two endings, held until the next start.

    The indexes and values above are illustrative: take the real ones for your
    terminal from its documentation, or from its CoE directory in the I/O
    configuration. The Net ID is the EtherCAT master's: Beckhoff's
    documentation notes that a slave's AMS Net ID corresponds to its master's,
    and that the individual slave is reached through the port, which is its
    EtherCAT address. Both are visible in the I/O configuration, and the
    slave's InfoData.AdsAddr carries them at runtime.
*)
PROGRAM TerminalReadMain
VAR
    Slave14Sdo    : EcCoeSdoAccess(NetId := GVL_Site.EtherCatMasterNetId, SlaveAddr := 1014);
    Slave14Config : CoeVerification(Name := 'Slave 14 parameters', Sdo := Slave14Sdo,
                                    Parameters := GVL_Coe.Slave14Parameters, Count := 4);
    // ... health, channels and the SlaveStatus facade, as on the Facade page
END_VAR

Slave14Config.CyclicLogic();          // drives its SDO access too
Slave14.CyclicLogic();                // the facade, after its parts

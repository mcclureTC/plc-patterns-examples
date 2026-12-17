(*
    ABOUT THIS BLOCK
    From the page "Adapter", section "Structured Text / 4. The vendor block
    adapter".
    https://mccluretc.github.io/DesignPatterns/patterns/adapter/

    Role in the pattern: Adaptee. What already exists, and doesn't fit.
    Neither changes.

    The older drive comes with its vendor's library block. The block below is
    fictional, but it's typical of vendor drive libraries: inputs and outputs,
    Hungarian names, and a structure for the drive's process image passed in
    and out. It isn't ours, so it keeps its names and its style; the adapter
    is where they stop.

    Used here by: LegacyDriveAdapter.
*)
FUNCTION_BLOCK FB_VDrvSpeed
VAR_INPUT
    bEnable   : BOOL;        // power stage on
    bRun      : BOOL;        // run at nSetRpm
    nSetRpm   : INT;
    bAckError : BOOL;        // rising edge acknowledges an error
END_VAR
VAR_OUTPUT
    bReady    : BOOL;
    bRunning  : BOOL;
    nActRpm   : INT;
    bError    : BOOL;
    nErrorId  : UDINT;
END_VAR
VAR_IN_OUT
    stDrive   : ST_VDrvIo;   // the drive's process image
END_VAR
